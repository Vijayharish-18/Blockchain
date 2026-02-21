# main.py
import os
import base64
import io
from cryptography.hazmat.backends import default_backend
from cryptography.hazmat.primitives import hashes
from cryptography.hazmat.primitives.kdf.pbkdf2 import PBKDF2HMAC
from cryptography.fernet import Fernet
import math
from flask import Flask, render_template, Response, redirect, request, session, abort, url_for
import mysql.connector
import hashlib
from datetime import datetime
from datetime import date
import datetime
import random
from random import seed
from random import randint
from urllib.request import urlopen
import webbrowser
#import rsa
#from matplotlib.backends.backend_agg import FigureCanvasAgg as FigureCanvas
#from matplotlib.figure import Figure
import matplotlib.pyplot as plt
import pandas as pd
import numpy as np

from werkzeug.utils import secure_filename
from PIL import Image
#import stepic
import urllib.request
import urllib.parse
import socket
from Crypto import Random
from Crypto.Cipher import AES

#import seaborn as sns
#import warnings
#warnings.filterwarnings('ignore')
import csv
#import codecs
#from flask import (jsonify, request)


mydb = mysql.connector.connect(
  host="localhost",
  user="root",
  password="",
  charset="utf8",
  database="healthchain"

)
app = Flask(__name__)
##session key
app.secret_key = 'abcdef'
#######
UPLOAD_FOLDER = 'static/upload'
ALLOWED_EXTENSIONS = { 'csv'}
app.config['UPLOAD_FOLDER'] = UPLOAD_FOLDER
#####
#####

class AESCipher(object):

    def __init__(self, key):
        self.bs = AES.block_size
        self.key = hashlib.sha256(key.encode()).digest()

    def encrypt(self, raw):
        raw = self._pad(raw)
        iv = Random.new().read(AES.block_size)
        cipher = AES.new(self.key, AES.MODE_CBC, iv)
        return base64.b64encode(iv + cipher.encrypt(raw.encode()))

    def decrypt(self, enc):
        enc = base64.b64decode(enc)
        iv = enc[:AES.block_size]
        cipher = AES.new(self.key, AES.MODE_CBC, iv)
        return self._unpad(cipher.decrypt(enc[AES.block_size:])).decode('utf-8')

    def _pad(self, s):
        return s + (self.bs - len(s) % self.bs) * chr(self.bs - len(s) % self.bs)

    @staticmethod
    def _unpad(s):
        return s[:-ord(s[len(s)-1:])]
    
@app.route('/', methods=['GET', 'POST'])
def index():
    msg=""
    

    return render_template('web/index.html',msg=msg)

@app.route('/login', methods=['GET', 'POST'])
def login():
    msg=""

    
    if request.method=='POST':
        uname=request.form['uname']
        pwd=request.form['pass']
        cursor = mydb.cursor()
        cursor.execute('SELECT * FROM hc_patient WHERE uname = %s AND pass = %s', (uname, pwd))
        account = cursor.fetchone()
        if account:
            session['username'] = uname
            return redirect(url_for('pat_home'))
        else:
            msg = 'Incorrect username/password!'
    return render_template('web/login.html',msg=msg)

@app.route('/login_hos', methods=['GET', 'POST'])
def login_hos():
    msg=""
    act=request.args.get("act")
    
    if request.method=='POST':
        uname=request.form['uname']
        pwd=request.form['pass']
        cursor = mydb.cursor()
        cursor.execute('SELECT * FROM hc_hospital WHERE uname = %s AND pass = %s AND status=1', (uname, pwd))
        account = cursor.fetchone()
        if account:
            session['username'] = uname
            return redirect(url_for('hos_home'))
        else:
            msg = 'Incorrect username/password!'
    return render_template('web/login_hos.html',msg=msg,act=act)

@app.route('/login_chain', methods=['GET', 'POST'])
def login_chain():
    msg=""

    
    if request.method=='POST':
        uname=request.form['uname']
        pwd=request.form['pass']
        cursor = mydb.cursor()
        cursor.execute('SELECT * FROM admin WHERE username = %s AND password = %s', (uname, pwd))
        account = cursor.fetchone()
        if account:
            session['username'] = uname
            return redirect(url_for('admin'))
        else:
            msg = 'Incorrect username/password!'
    return render_template('web/login_chain.html',msg=msg)


@app.route('/reg', methods=['GET', 'POST'])
def reg():
    msg=""
    mobile=""
    mess=""
    mycursor = mydb.cursor()
    if request.method=='POST':
        aadhar=request.form['aadhar']
        mobile=request.form['mobile']
        cursor = mydb.cursor()
        
        session['aadhar'] = aadhar
        session['mobile'] = mobile

        mycursor.execute("SELECT count(*) FROM hc_patient where aadhar=%s",(aadhar,))
        cnt = mycursor.fetchone()[0]
        if cnt==0:
            otp=randint(1000,9999)
            ff=open("num.txt","w")
            ff.write(str(otp))
            ff.close()
            mess="OTP: "+str(otp)
            #url="http://iotcloud.co.in/testsms/sms.php?sms=emr&name=User&mess="+mess+"&mobile="+str(mobile)
           
            #webbrowser.open_new(url)
            #return redirect(url_for('reg_otp'))
            msg="ok"
        else:
            msg="Aadhar No. already exist!"
            
    return render_template('web/reg.html',msg=msg,mobile=mobile,mess=mess)

@app.route('/reg_otp', methods=['GET', 'POST'])
def reg_otp():
    msg=""


    if request.method=='POST':
        key=request.form['key']
       
        ff=open("num.txt","r")
        otp=ff.read()
        ff.close()
        if otp==key:
            return redirect(url_for('register'))
        else:
            msg="OTP wrong!"
            
    return render_template('web/reg_otp.html',msg=msg)

def generateKeys(prk,pbk):
    (publicKey, privateKey) = rsa.newkeys(1024)
    with open('keys/'+pbk, 'wb') as p:
        p.write(publicKey.save_pkcs1('PEM'))
    with open('keys/'+prk, 'wb') as p:
        p.write(privateKey.save_pkcs1('PEM'))


@app.route('/register', methods=['GET', 'POST'])
def register():
    msg=""
    act=""
    email=""
    mess=""
    aadhar = session['aadhar']
    mobile = session['mobile']
    print(aadhar)
    
    mycursor = mydb.cursor()
    mycursor.execute("SELECT max(id)+1 FROM hc_patient")
    maxid = mycursor.fetchone()[0]
    if maxid is None:
        maxid=1

    uname="PT"+str(maxid)
    if request.method=='POST':
        name=request.form['name']
        gender=request.form['gender']
        dob=request.form['dob']
        
        address=request.form['address']
        email=request.form['email']
        
        pass1=request.form['pass']
        
        prk="prk_"+str(maxid)+".pem"
        pbk="pbk_"+str(maxid)+".pem"
        generateKeys(prk,pbk)

        key=randint(10000,99999)
        mycursor.execute("SELECT count(*) FROM hc_patient where uname=%s",(uname,))
        cnt = mycursor.fetchone()[0]
        
        if cnt==0:
            sql = "INSERT INTO hc_patient(id,name,gender,dob,mobile,email,address,uname,pass,aadhar,ukey) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s,%s)"
            val = (maxid,name,gender,dob,mobile,email,address,uname,pass1,aadhar,key)
            mycursor.execute(sql, val)
            mydb.commit()            
            print(mycursor.rowcount, "Registered Success")
            

            mess="Patient ID:"+uname+", Name:"+name+", Password:"+pass1+", Hash Key:"+str(key)
            #if mycursor.rowcount==1:
            #url="http://iotcloud.co.in/testmail/testmail1.php?email="+email+"&message="+message
            #webbrowser.open_new(url)
            #return redirect(url_for('index',act=act))
            msg="success"
        else:
            msg='Already Exist'
    return render_template('web/register.html',msg=msg,uname=uname,email=email,mess=mess)


@app.route('/reg_hos', methods=['GET', 'POST'])
def reg_hos():
    msg=""
    act=request.args.get("act")
    
    
    mycursor = mydb.cursor()
    mycursor.execute("SELECT max(id)+1 FROM hc_hospital")
    maxid = mycursor.fetchone()[0]
    if maxid is None:
        maxid=1
    if request.method=='POST':
        name=request.form['name']
        mobile=request.form['mobile']
        address=request.form['address']
        email=request.form['email']
        uname=request.form['uname']
        pass1=request.form['pass']
        
     

        mycursor.execute("SELECT count(*) FROM hc_hospital where uname=%s",(uname,))
        cnt = mycursor.fetchone()[0]
        
        if cnt==0:
            sql = "INSERT INTO hc_hospital(id,name,mobile,email,address,uname,pass,status) VALUES (%s, %s, %s, %s, %s, %s, %s, %s)"
            val = (maxid,name,mobile,email,address,uname,pass1,'0')
            mycursor.execute(sql, val)
            mydb.commit()            
            print(mycursor.rowcount, "Registered Success")
            act="success"
            if mycursor.rowcount==1:
                return redirect(url_for('login_hos',act=act))
        else:
            msg='Already Exist'
    return render_template('web/reg_hos.html',msg=msg,act=act)


@app.route('/login_staff', methods=['GET', 'POST'])
def login_staff():
    msg=""

    
    if request.method=='POST':
        uname=request.form['uname']
        pwd=request.form['pass']
        cursor = mydb.cursor()
        cursor.execute('SELECT * FROM hc_staff WHERE uname = %s AND pass = %s', (uname, pwd))
        account = cursor.fetchone()
        if account:
            session['username'] = uname

            
            return redirect(url_for('staff_home'))
        else:
            msg = 'Incorrect username/password!'
    return render_template('web/login_staff.html',msg=msg)


def loadKeys(pbk,prk):
    with open('keys/'+pbk, 'rb') as p:
        publicKey = rsa.PublicKey.load_pkcs1(p.read())
    with open('keys/'+prk, 'rb') as p:
        privateKey = rsa.PrivateKey.load_pkcs1(p.read())
    return privateKey, publicKey


def encrypt(message, key):
    return rsa.encrypt(message.encode('ascii'), key)

def decrypt(ciphertext, key):
    try:
        return rsa.decrypt(ciphertext, key).decode('ascii')
    except:
        return False

#Blockchain
class Blockchain:
    def __init__(self):
        self.current_transactions = []
        self.chain = []
        self.nodes = set()

        # Create the genesis block
        self.new_block(previous_hash='1', proof=100)

    def register_node(self, address):
        """
        Add a new node to the list of nodes

        :param address: Address of node. Eg. 'http://192.168.0.5:5000'
        """

        parsed_url = urlparse(address)
        if parsed_url.netloc:
            self.nodes.add(parsed_url.netloc)
        elif parsed_url.path:
            # Accepts an URL without scheme like '192.168.0.5:5000'.
            self.nodes.add(parsed_url.path)
        else:
            raise ValueError('Invalid URL')


    def valid_chain(self, chain):
        """
        Determine if a given blockchain is valid

        :param chain: A blockchain
        :return: True if valid, False if not
        """

        last_block = chain[0]
        current_index = 1

        while current_index < len(chain):
            block = chain[current_index]
            print(f'{last_block}')
            print(f'{block}')
            print("\n-----------\n")
            # Check that the hash of the block is correct
            last_block_hash = self.hash(last_block)
            if block['previous_hash'] != last_block_hash:
                return False

            # Check that the Proof of Work is correct
            if not self.valid_proof(last_block['proof'], block['proof'], last_block_hash):
                return False

            last_block = block
            current_index += 1

        return True

    def resolve_conflicts(self):
        """
        This is our consensus algorithm, it resolves conflicts
        by replacing our chain with the longest one in the network.

        :return: True if our chain was replaced, False if not
        """

        neighbours = self.nodes
        new_chain = None

        # We're only looking for chains longer than ours
        max_length = len(self.chain)

        # Grab and verify the chains from all the nodes in our network
        for node in neighbours:
            response = requests.get(f'http://{node}/chain')

            if response.status_code == 200:
                length = response.json()['length']
                chain = response.json()['chain']

                # Check if the length is longer and the chain is valid
                if length > max_length and self.valid_chain(chain):
                    max_length = length
                    new_chain = chain

        # Replace our chain if we discovered a new, valid chain longer than ours
        if new_chain:
            self.chain = new_chain
            return True

        return False

    def new_block(self, proof, previous_hash):
        """
        Create a new Block in the Blockchain

        :param proof: The proof given by the Proof of Work algorithm
        :param previous_hash: Hash of previous Block
        :return: New Block
        """

        block = {
            'index': len(self.chain) + 1,
            'timestamp': time(),
            'transactions': self.current_transactions,
            'proof': proof,
            'previous_hash': previous_hash or self.hash(self.chain[-1]),
        }

        # Reset the current list of transactions
        self.current_transactions = []

        self.chain.append(block)
        return block

    def new_transaction(self, sender, recipient, amount):
        """
        Creates a new transaction to go into the next mined Block

        :param sender: Address of the Sender
        :param recipient: Address of the Recipient
        :param amount: Amount
        :return: The index of the Block that will hold this transaction
        """
        self.current_transactions.append({
            'sender': sender,
            'recipient': recipient,
            'amount': amount,
        })

        return self.last_block['index'] + 1

    @property
    def last_block(self):
        return self.chain[-1]

    @staticmethod
    def hash(block):
        """
        Creates a SHA-256 hash of a Block

        :param block: Block
        """

        # We must make sure that the Dictionary is Ordered, or we'll have inconsistent hashes
        block_string = json.dumps(block, sort_keys=True).encode()
        return hashlib.sha256(block_string).hexdigest()

    def proof_of_work(self, last_block):
        """
        Simple Proof of Work Algorithm:

         - Find a number p' such that hash(pp') contains leading 4 zeroes
         - Where p is the previous proof, and p' is the new proof
         
        :param last_block: <dict> last Block
        :return: <int>
        """

        last_proof = last_block['proof']
        last_hash = self.hash(last_block)

        proof = 0
        while self.valid_proof(last_proof, proof, last_hash) is False:
            proof += 1

        return proof

    @staticmethod
    def valid_proof(last_proof, proof, last_hash):
        """
        Validates the Proof

        :param last_proof: <int> Previous Proof
        :param proof: <int> Current Proof
        :param last_hash: <str> The hash of the Previous Block
        :return: <bool> True if correct, False if not.

        """

        guess = f'{last_proof}{proof}{last_hash}'.encode()
        guess_hash = hashlib.sha256(guess).hexdigest()
        return guess_hash[:4] == "0000"

def mine():
    # We run the proof of work algorithm to get the next proof...
    last_block = blockchain.last_block
    proof = blockchain.proof_of_work(last_block)

    # We must receive a reward for finding the proof.
    # The sender is "0" to signify that this node has mined a new coin.
    blockchain.new_transaction(
        sender="0",
        recipient=node_identifier,
        amount=1,
    )

    # Forge the new Block by adding it to the chain
    previous_hash = blockchain.hash(last_block)
    block = blockchain.new_block(proof, previous_hash)

    response = {
        'message': "New Block Forged",
        'index': block['index'],
        'transactions': block['transactions'],
        'proof': block['proof'],
        'previous_hash': block['previous_hash'],
    }
    return jsonify(response), 200


def new_transaction():
    values = request.get_json()

    # Check that the required fields are in the POST'ed data
    required = ['sender', 'recipient', 'amount']
    if not all(k in values for k in required):
        return 'Missing values', 400

    # Create a new Transaction
    index = blockchain.new_transaction(values['sender'], values['recipient'], values['amount'])

    response = {'message': f'Transaction will be added to Block {index}'}
    return jsonify(response), 201

def full_chain():
    response = {
        'chain': blockchain.chain,
        'length': len(blockchain.chain),
    }
    return jsonify(response), 200



def register_nodes():
    values = request.get_json()

    nodes = values.get('nodes')
    if nodes is None:
        return "Error: Please supply a valid list of nodes", 400

    for node in nodes:
        blockchain.register_node(node)

    response = {
        'message': 'New nodes have been added',
        'total_nodes': list(blockchain.nodes),
    }
    return jsonify(response), 201

def consensus():
    replaced = blockchain.resolve_conflicts()

    if replaced:
        response = {
            'message': 'Our chain was replaced',
            'new_chain': blockchain.chain
        }
    else:
        response = {
            'message': 'Our chain is authoritative',
            'chain': blockchain.chain
        }

    return jsonify(response), 200

@app.route('/pat_home', methods=['GET', 'POST'])
def pat_home():
    msg=""
    uname=""
    doctor=""
    act=request.args.get("act")
    if 'username' in session:
        uname = session['username']
    st=""
    
    cursor = mydb.cursor()
    cursor.execute('SELECT * FROM hc_patient WHERE uname = %s', (uname, ))
    data = cursor.fetchone()

    cursor.execute('SELECT * FROM hc_doctor')
    data2 = cursor.fetchall()

    if data[12]=="":
        s=1
    else:
        cursor.execute('SELECT * FROM hc_doctor where uname=%s',(data[12],))
        d3 = cursor.fetchone()
        doctor=d3[1]

    if request.method=='POST':
        st="1"

    if act=="ok":
        docid=request.args.get("docid")
        cursor.execute("update hc_patient set doctor=%s where uname=%s",(docid,uname))
        mydb.commit()
        return redirect(url_for('pat_home'))
        
    return render_template('pat_home.html',msg=msg, data=data,st=st,data2=data2,doctor=doctor)

@app.route('/admin', methods=['GET', 'POST'])
def admin():
    msg=""
    act=request.args.get("act")
    if 'username' in session:
        uname = session['username']
    
    cursor = mydb.cursor()
    cursor.execute('SELECT * FROM hc_hospital')
    data = cursor.fetchall()

    cursor.execute('SELECT * FROM hc_lab')
    data2 = cursor.fetchall()

    if act=="yes":
        hid=request.args.get("hid")
        cursor.execute("update hc_hospital set status=1 where id=%s",(hid,))
        mydb.commit()

        return redirect(url_for('admin'))

    if act=="lab":
        lid=request.args.get("lid")
        cursor.execute("update hc_lab set status=1 where id=%s",(lid,))
        mydb.commit()

        return redirect(url_for('admin'))

        
    return render_template('admin.html',msg=msg, data=data, data2=data2,act=act)



@app.route('/hos_home', methods=['GET', 'POST'])
def hos_home():
    msg=""
    act=request.args.get("act")
    em=request.args.get("em")
    mess=request.args.get("mess")
    if 'username' in session:
        uname = session['username']
    
    mycursor = mydb.cursor()
    mycursor.execute('SELECT * FROM hc_hospital where uname=%s',(uname,))
    data1 = mycursor.fetchone()
    name=data1[1]

    
    mycursor.execute("SELECT max(id)+1 FROM hc_doctor")
    maxid = mycursor.fetchone()[0]
    if maxid is None:
        maxid=1
    did="DT"+str(maxid)
    
    if request.method=='POST':
        docid=request.form['docid']
        name=request.form['name']
        mobile=request.form['mobile']
        email=request.form['email']
        
        now = datetime.datetime.now()
        rdate=now.strftime("%d-%m-%Y")
        pass1="1234"
        
        sql = "INSERT INTO hc_doctor(id,name,mobile,email,uname,pass,hname) VALUES (%s, %s, %s, %s, %s, %s,%s)"
        val = (maxid,name,mobile,email,docid,pass1,uname)
        mycursor.execute(sql, val)
        mydb.commit()            
        print(mycursor.rowcount, "Registered Success")
        msg="Register success"
        mess="Doctor: "+name+", Doctor ID:"+docid+", Password:"+pass1
        return redirect(url_for('hos_home',act='add',em=email,mess=mess))
        
    mycursor.execute('SELECT * FROM hc_doctor where hname=%s',(uname,))
    data = mycursor.fetchall()

    if act=="del":
        did=request.args.get("did")
        mycursor.execute("delete from hc_doctor where id=%s",(did,))
        mydb.commit()
        return redirect(url_for('hos_home'))
        
    return render_template('hos_home.html',msg=msg, name=name, did=did, data1=data1, data=data, act=act, em=em, mess=mess)

@app.route('/hos_staff', methods=['GET', 'POST'])
def hos_staff():
    msg=""
    act=request.args.get("act")
    em=request.args.get("em")
    mess=request.args.get("mess")
    if 'username' in session:
        uname = session['username']
    
    mycursor = mydb.cursor()
    mycursor.execute('SELECT * FROM hc_hospital where uname=%s',(uname,))
    data1 = mycursor.fetchone()
    name=data1[1]

    
    mycursor.execute("SELECT max(id)+1 FROM hc_staff")
    maxid = mycursor.fetchone()[0]
    if maxid is None:
        maxid=1
    sid="ST"+str(maxid)
    
    if request.method=='POST':
        staffid=request.form['staffid']
        name=request.form['name']
        mobile=request.form['mobile']
        email=request.form['email']
        
        now = datetime.datetime.now()
        rdate=now.strftime("%d-%m-%Y")
        pass1="1234"
        
        sql = "INSERT INTO hc_staff(id,name,mobile,email,uname,pass,hname) VALUES (%s, %s, %s, %s, %s, %s,%s)"
        val = (maxid,name,mobile,email,staffid,pass1,uname)
        mycursor.execute(sql, val)
        mydb.commit()            
        print(mycursor.rowcount, "Registered Success")
        msg="Register success"
        mess="Staff: "+name+", Staff ID:"+staffid+", Password:"+pass1
        return redirect(url_for('hos_staff',act='add',em=email,mess=mess))
        
    mycursor.execute('SELECT * FROM hc_staff where hname=%s',(uname,))
    data = mycursor.fetchall()

    if act=="del":
        did=request.args.get("did")
        mycursor.execute("delete from hc_staff where id=%s",(did,))
        mydb.commit()
        return redirect(url_for('hos_staff'))
        
    return render_template('hos_staff.html',msg=msg, name=name, sid=sid, data1=data1, data=data, act=act, em=em, mess=mess)


@app.route('/logout')
def logout():
    # remove the username from the session if it is there
    session.pop('username', None)
    return redirect(url_for('index'))



if __name__ == '__main__':
    app.run(host='0.0.0.0', debug=True)


