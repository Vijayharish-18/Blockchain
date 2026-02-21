-- phpMyAdmin SQL Dump
-- version 2.11.6
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Sep 08, 2025 at 02:33 PM
-- Server version: 5.0.51
-- PHP Version: 5.2.6

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `autoimmune_ai`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `username` varchar(20) NOT NULL,
  `password` varchar(20) NOT NULL,
  `email` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`username`, `password`, `email`) VALUES
('admin', 'admin', 'admin@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `doctor`
--

CREATE TABLE `doctor` (
  `id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL,
  `mobile` bigint(20) NOT NULL,
  `email` varchar(30) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `pass` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `doctor`
--

INSERT INTO `doctor` (`id`, `name`, `mobile`, `email`, `uname`, `pass`) VALUES
(1, 'Siva', 9567834223, 'siva@gmail.com', 'siva', '1234'),
(2, 'Ram', 9360967387, 'ram@gmail.com', 'ram', '1234');

-- --------------------------------------------------------

--
-- Table structure for table `hc_data`
--

CREATE TABLE `hc_data` (
  `id` int(11) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `name` varchar(50) NOT NULL,
  `detail` text NOT NULL,
  `rdate` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hc_data`
--

INSERT INTO `hc_data` (`id`, `uname`, `name`, `detail`, `rdate`) VALUES
(4, 'PT2', 'BP: 68', 'Diabets', '25-02-2024');

-- --------------------------------------------------------

--
-- Table structure for table `hc_doctor`
--

CREATE TABLE `hc_doctor` (
  `id` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `mobile` bigint(20) NOT NULL,
  `email` varchar(40) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `pass` varchar(20) NOT NULL,
  `hname` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hc_doctor`
--

INSERT INTO `hc_doctor` (`id`, `name`, `mobile`, `email`, `uname`, `pass`, `hname`) VALUES
(1, 'M.Ramesh M.D', 8899652254, 'ramesh@gmail.com', 'DT1', '1234', 'apollo');

-- --------------------------------------------------------

--
-- Table structure for table `hc_files`
--

CREATE TABLE `hc_files` (
  `id` int(11) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `file_type` varchar(100) NOT NULL,
  `file_content` varchar(100) NOT NULL,
  `upload_file` varchar(100) NOT NULL,
  `rdate` varchar(20) NOT NULL,
  `upload_by` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hc_files`
--

INSERT INTO `hc_files` (`id`, `uname`, `file_type`, `file_content`, `upload_file`, `rdate`, `upload_by`) VALUES
(5, 'PT2', 'text/plain', 'my data', 'F5scheme1.txt', '25-02-2024', 'sslab');

-- --------------------------------------------------------

--
-- Table structure for table `hc_hospital`
--

CREATE TABLE `hc_hospital` (
  `id` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `mobile` bigint(20) NOT NULL,
  `email` varchar(40) NOT NULL,
  `address` varchar(50) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `pass` varchar(20) NOT NULL,
  `status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hc_hospital`
--

INSERT INTO `hc_hospital` (`id`, `name`, `mobile`, `email`, `address`, `uname`, `pass`, `status`) VALUES
(1, 'Apollo', 9011122122, 'apollo@gmail.com', 'Chennai', 'apollo', '1234', 1);

-- --------------------------------------------------------

--
-- Table structure for table `hc_lab`
--

CREATE TABLE `hc_lab` (
  `id` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `mobile` bigint(20) NOT NULL,
  `email` varchar(40) NOT NULL,
  `address` varchar(50) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `pass` varchar(20) NOT NULL,
  `status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hc_lab`
--

INSERT INTO `hc_lab` (`id`, `name`, `mobile`, `email`, `address`, `uname`, `pass`, `status`) VALUES
(1, 'SS Lab', 8880177245, 'sslab@gmail.com', 'Chennai', 'sslab', '1234', 1);

-- --------------------------------------------------------

--
-- Table structure for table `hc_med`
--

CREATE TABLE `hc_med` (
  `id` int(11) NOT NULL,
  `medicine` varchar(100) NOT NULL,
  `medicine2` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hc_med`
--

INSERT INTO `hc_med` (`id`, `medicine`, `medicine2`) VALUES
(1, 'Acetaminophen', 'Actifed'),
(2, 'Acetaminophen', 'Alka-Seltzer Plus LiquidGels');

-- --------------------------------------------------------

--
-- Table structure for table `hc_medicine`
--

CREATE TABLE `hc_medicine` (
  `id` int(11) NOT NULL,
  `doctor` varchar(20) NOT NULL,
  `patient` varchar(20) NOT NULL,
  `medicine` varchar(100) NOT NULL,
  `detail` text NOT NULL,
  `rdate` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hc_medicine`
--

INSERT INTO `hc_medicine` (`id`, `doctor`, `patient`, `medicine`, `detail`, `rdate`) VALUES
(1, 'DT1', 'PT1', 'Acetaminophen', '500mg, 3 days, Morning and Night', '12-02-2025');

-- --------------------------------------------------------

--
-- Table structure for table `hc_patient`
--

CREATE TABLE `hc_patient` (
  `id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL,
  `gender` varchar(19) NOT NULL,
  `dob` varchar(20) NOT NULL,
  `mobile` bigint(20) NOT NULL,
  `email` varchar(30) NOT NULL,
  `address` varchar(50) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `pass` varchar(20) NOT NULL,
  `aadhar` varchar(20) NOT NULL,
  `utype` varchar(20) NOT NULL,
  `ukey` varchar(20) NOT NULL,
  `doctor` varchar(20) NOT NULL,
  `doctor_key` varchar(50) NOT NULL,
  PRIMARY KEY  (`uname`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hc_patient`
--

INSERT INTO `hc_patient` (`id`, `name`, `gender`, `dob`, `mobile`, `email`, `address`, `uname`, `pass`, `aadhar`, `utype`, `ukey`, `doctor`, `doctor_key`) VALUES
(3, 'Girija', 'Female', '1990-06-05', 9894442716, 'girija@gmail.com', 'Salem', 'girija', '123456', '255841126993', '', '42638', '', ''),
(1, 'Dinesh', 'Male', '1996-06-17', 9978856714, 'dinesh@gmail.com', '33,KS Nagar', 'PT1', '1234', '246813571123', '', '12345', 'DT1', ''),
(2, 'Ramesh', 'Male', '1999-06-05', 9895917855, 'bgeduscanner@gmail.com', '44,KR Nagar', 'PT2', '123456', '234456678991', '', '54877', 'DT1', 'dca8e0ae');

-- --------------------------------------------------------

--
-- Table structure for table `hc_remotedata`
--

CREATE TABLE `hc_remotedata` (
  `id` int(11) NOT NULL,
  `patient_id` varchar(20) NOT NULL,
  `doctor_id` varchar(20) NOT NULL,
  `health_data` varchar(200) NOT NULL,
  `date_time` timestamp NOT NULL default CURRENT_TIMESTAMP on update CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hc_remotedata`
--

INSERT INTO `hc_remotedata` (`id`, `patient_id`, `doctor_id`, `health_data`, `date_time`) VALUES
(3, 'PT2', 'DT1', 'T/ztx/CxilSl53Lz6j2884t91zx+vuzDFwzjUOrFN6I=', '2024-02-25 12:52:00'),
(3, 'PT2', 'DT1', 'Z1DtX6cXcUNKGDGD/wDGhngkwZhbC02oOo+uWLfWuts=', '2024-02-25 12:52:21'),
(3, 'PT2', 'DT1', '7D/s/iTAY708NtCOBBRaFH5KRbbGXjpTetaUn4Ly+sQ=', '2024-02-25 12:52:31'),
(3, 'PT2', 'DT1', 'qzfwFO9COR0ucrSqAeEpFzN1eCiIJWylim4VzQjqyLY=', '2024-02-25 12:52:41'),
(3, 'PT2', 'DT1', 'upeIE0wGRxsfidmDLhbNSwfxCGI7KUGAFMkpji3Nztk=', '2024-02-25 13:16:23'),
(3, 'PT2', 'DT1', 'TGUWQH/2P/KijFKjkZtoy6naAKbh0Be/dQiUFoepuXw=', '2024-02-25 13:16:50'),
(3, 'PT2', 'DT1', 'BnuvabUOEQrSwUgZTp4S9z+uoY16oZOo7neV5TNK+CQ=', '2024-02-25 13:17:00'),
(3, 'PT2', 'DT1', '6Q5ABoGCycALhcC0CjPrKwsNf5fJCcUfYZwuG6aiPYM=', '2024-02-25 13:17:11'),
(3, 'PT2', 'DT1', 'SGEHs6EJ6OZOZeTxfdGZzex4phr1lzsORVlDFrymLHk=', '2024-02-25 13:17:23'),
(3, 'PT2', 'DT1', 'ZNA5YXbogEnx7Vh0EUi5axamqK75am/pNJpycrH4+ec=', '2024-02-25 13:17:48'),
(3, 'PT2', 'DT1', 'BUsfWPEfLlwOtLJCU9HPIKi3F1PGB78Vdym5lX/OvTI=', '2024-02-25 13:17:58'),
(3, 'PT2', 'DT1', 'iVDaga0li5zAjnut0ooF9lnuf1ZDgeYzNBDznIxa7vI=', '2024-02-25 13:18:09'),
(3, 'PT2', 'DT1', 't1QxR52kV6880Y1tBcQWxg0AhVpb8i92Hr86tMtxWrk=', '2024-02-25 13:18:20'),
(3, 'PT2', 'DT1', 'sUOzeCRbcc6YeYDmkZyCFDgQjotzaSdj4OkFP6dqTPU=', '2024-02-25 13:18:31'),
(3, 'PT2', 'DT1', 'LBRYxqcgITKMC6pYPJIyM/T2bbY2pgXCeIE5JIZxkQ8=', '2024-02-25 13:18:42'),
(3, 'PT2', 'DT1', 'QjRS1nkFU1+IZYN5ZIdC0oKz97a/k8ArRRWuxP1Wr1M=', '2024-02-25 13:18:53'),
(3, 'PT2', 'DT1', '2T1BfOoNbD/6AjSbTRB6C8rdbc70hPk6U+GI6wAv6+0=', '2024-02-25 13:19:04'),
(3, 'PT2', 'DT1', 'z93Gm7m7RXvG4W8fXweG2GeK+FfIZ8sDpvSPwsorzEk=', '2024-02-25 13:21:03'),
(3, 'PT2', 'DT1', 'iV99JBCl60IC4zj3nMNOY8P1e8qw2laoZgBnN5K43d0=', '2024-02-25 13:21:08'),
(3, 'PT2', 'DT1', 'tX4G2Ug6qPpWFE2Kfp9WcET4dp/Q30EH3mPhAFF33WM=', '2024-02-25 13:21:24'),
(3, 'PT2', 'DT1', '1qBFfzmajVMbW4p3uspedddtaAxvPilmLkHc06fQlr4=', '2024-02-25 13:29:17'),
(3, 'PT2', 'DT1', 'BQMx2PhbWQrHNl+beluqj8bpTG/tQydqLEDlLOD/CI0=', '2024-02-25 13:29:35'),
(3, 'PT2', 'DT1', 'jjaJVj5sXTrvspi6Tl+bgHy6BSuIyUbjtpyHbVTFb38=', '2024-02-25 13:29:45'),
(3, 'PT2', 'DT1', 'dpICe7yppJ9XTilo9EBUAe5Q74S/EpbIrf/mH5XX/Xw=', '2024-02-25 13:30:16'),
(3, 'PT2', 'DT1', 'V7i0HzN1gqnzSKVynulnoqU1zArNxT82T/k0JhL2TBk=', '2024-02-25 13:30:27'),
(3, 'PT2', 'DT1', '/Oq2sk0FEi1YHk9PyzhydgGm08X/vGVcUZ9FlSaDKkI=', '2024-02-25 13:30:38'),
(3, 'PT2', 'DT1', 'WkvmldN8SQPzj4FPDGayuklMEABJvzfNxeVndGKljLE=', '2024-02-25 13:30:49'),
(3, 'PT2', 'DT1', 'qxLFsrSqbwQAF8/IS5cn0iSdwaFWy72aQWJ7Mvp6Bws=', '2024-02-25 13:31:00'),
(3, 'PT2', 'DT1', 't9tz8fwztlNdtNyhVAB1Wc51jfN9Z0sLHjSCdK6eTDY=', '2024-02-25 13:31:11'),
(4, 'PT2', 'DT1', 'E7PrFF4/NJqC2cl8l+CElY47O6UTdvJJajV5K781AbU=', '2024-02-25 13:31:22'),
(5, 'PT2', 'DT1', 'L24MIabPOsvtg/k0H4hxK11qIXDsnopcsz5/ZMSZWVw=', '2024-02-25 13:33:26'),
(6, 'PT2', 'DT1', 'QnvK4Gp/hQ+Za+VoIOaSVSCBEtlJ4lKx15KkyqnrU1U=', '2024-02-25 13:33:46'),
(7, 'PT2', 'DT1', 'PB2tPp0X9heY/cxUpk8zGvGWNT4S5vtIvllowKSQNYo=', '2024-02-25 13:33:57'),
(8, 'PT2', 'DT1', 'eqqy8RO6Un1RQlftzfUonDpjvd0OyzCfAxpyNLDMQcM=', '2024-02-25 13:34:07'),
(9, 'PT2', 'DT1', 'IOGcFtf8jpvohsZ+m1NyFUaR5c+2L+h/JNsCYQGOsww=', '2024-02-25 13:34:17'),
(10, 'PT2', 'DT1', 'R8nAWgbiuRBvITg7/lfZMNXuvo5LC7GVBBzWczG+dh8=', '2024-02-25 13:34:27'),
(11, 'PT2', 'DT1', 'JCPxk1JeEeSHvL10Zi3mqYDFhXf8dXk/mF29T7GXVfQ=', '2024-02-25 13:34:44'),
(12, 'PT2', 'DT1', 'MCeOlfoHxmTj1QERuhkeTZG0EYIZOs0BRzNeCq0yhso=', '2024-02-25 13:34:54'),
(13, 'PT2', 'DT1', 'yVwVLNS9sBjH4YdAXMCL7V5y2X3BlKyZyZZLlfC/EyA=', '2024-02-25 13:35:05'),
(14, 'PT2', 'DT1', 'MxcXU6F2VKavj73ivZEDGzmYBbEK8yeosyrU38O1z20=', '2024-02-25 13:35:16'),
(15, 'PT2', 'DT1', 'LjEMUxNFhQ1iEQ05BEi4JGe+mU7vhp42yIjIyxkuVzQ=', '2024-02-25 13:35:27'),
(16, 'PT2', 'DT1', 'ZyvJHVoYiiLx4MI+A5ZKLq3qjqVXz+Dw/c+w4eXtYQY=', '2024-02-25 13:35:38'),
(17, 'PT2', 'DT1', 'qic5fiRB6VcsTNlzAuETuf+IjyYwhEPHyQVqVhxyY1g=', '2024-02-25 13:36:08'),
(18, 'PT2', 'DT1', '6MBVmkA3AxsORMLMGXARlZA52PGmO2bIHOizIpMKwx0=', '2024-02-25 13:36:31'),
(19, 'PT2', 'DT1', 'kPVrtND+nXVrEPQH6+8tLWa2fOidbuRXbt0eyHIcIhM=', '2024-02-25 13:36:42'),
(20, 'PT2', 'DT1', '7mg9Relnv/zaOVb1i24S6195QMfg6lhJIonyZeN6LU4=', '2024-02-25 13:36:53'),
(21, 'PT2', 'DT1', '+oamTFB9HyXG5wM4To2CcI+Z0x+8xTcBoU460YF1DcE=', '2024-02-25 13:37:04'),
(22, 'PT2', 'DT1', 'HQ1QYq14a/nbeQoralzMBYUrX4NwRRcqITt6Je85DNM=', '2024-02-25 13:37:14'),
(23, 'PT2', 'DT1', 'c2nH6MgOMq8j0ompdCol/PSnIA2XXj27ImJIdyz+IMc=', '2024-02-25 13:37:31'),
(24, 'PT2', 'DT1', '50qZLwrwKw2zr6f4mB7zMOyF+2BrYOBK1Z0mHhqQoW8=', '2024-02-25 18:47:26'),
(25, 'PT2', 'DT1', '0b+ImVYxmeoOBeC+PXsYRxLcQCqryMoguBwqH1m0J6c=', '2024-02-25 18:47:51'),
(26, 'PT2', 'DT1', 'bIz++wIfx2M8kdnTHDfa606gTH/6FxhFl+onjC3n8M8=', '2024-02-25 18:48:02'),
(27, 'PT2', 'DT1', 'NVgUoBLxPhO6B+eRurU6W4i9zzmXYz01+0UEDgD/nG0=', '2024-02-25 18:48:12'),
(28, 'PT2', 'DT1', 'd/16v3v0av246IyVx50xlzSFws4kWnRvoXSXHCe8O4Y=', '2024-02-25 18:48:23'),
(29, 'PT2', 'DT1', 'vq2517aVrn0b6q23YAttHNAs6+q5ys7YWsWq4QPVOFQ=', '2024-02-25 18:48:33'),
(30, 'PT2', 'DT1', '7iyiDOOeAVynfpgrbYWzCD2WrfK4MqwFTXja+eBvtQU=', '2024-02-25 19:36:04'),
(31, 'PT2', 'DT1', 'tgNKtvozolLIHWxcLrdvu88k7aI/RT8Aiok+Y8bnOBo=', '2024-02-25 19:42:39'),
(32, 'PT2', 'DT1', 'thCUH8EYWArEENyVLVRHdAN7PakuOua987BuuWL0mVs=', '2024-02-25 19:48:03'),
(33, 'PT2', 'DT1', 'T/l5pYrjAEL49G5tCDQX7DbsbLbQvVoODemxyhW6CwY=', '2024-02-25 19:50:40'),
(34, 'PT2', 'DT1', 'k5fcweSz35CZdZUpCgbRNiRVhzBtp3c1EyN4GET0JOU=', '2024-02-25 19:53:04'),
(35, 'PT2', 'DT1', 'mIB14C2b5WwQArhT2eQT+OevQB6N/dXV6jc2A2Y5YLI=', '2024-02-25 19:54:49'),
(36, 'PT2', 'DT1', 'WQVtjEdDFWihW6UmV9gUpD731alw0t8aih4ilVJVPBw=', '2024-02-25 19:55:00'),
(37, 'PT2', 'DT1', '9Yg3VipVrdo7I8/TYtZV2rJSIadsYkP1NSImjWujPsI=', '2024-02-25 19:55:11'),
(38, 'PT2', 'DT1', 'Hor+lgAAwJFZUIpU/Nfoy+uVdTtwkyJzT4PYFrQsHYg=', '2024-02-25 19:55:22'),
(39, 'PT2', 'DT1', '1jyoMrgmXPRPErOaWn1qgr/s+cR0B8ESaEJBVI5Awjk=', '2024-02-25 19:55:32'),
(40, 'PT2', 'DT1', '1QK3/H87NDdIC0Bk7hagZdYNFXftXt8byGBMH7OVWQc=', '2024-02-25 20:52:05'),
(41, 'PT2', 'DT1', 'jiUwPMohKN6SHRhEQrYf5vuR2kCV0bXz4r2EBFf0u5s=', '2024-02-25 20:52:16'),
(42, 'PT2', 'DT1', 'kSPc6ClfBlFWFLDGh2x2ZAvMPSaac8ER3ntLpaQ7m4w=', '2024-02-25 20:52:27'),
(43, 'PT2', 'DT1', 'yCjBbnBCAoCqMGaGgg5Eywxuo3Mp3W2PxuiE7LSopF4=', '2024-02-25 20:52:37'),
(44, 'PT2', 'DT1', 'IKNIElYNhS09mmNYz4L7wRUldTaTa+rSn3R34GYuPls=', '2024-02-25 20:55:24'),
(45, 'PT2', 'DT1', 'WeQXvQhbmKElsmhZImxiu567jj7f/uqyVO+bPFEwqAQ=', '2024-02-25 20:56:05'),
(46, 'PT2', 'DT1', '+lZ4ObZOJ6i3DPChoh5CpGNbesYODlGKDBTBPmFAZFY=', '2024-02-25 20:56:16'),
(47, 'PT2', 'DT1', 'q4sLiZEIWqHN9a0YV1vlHq3Y/BNp762I52rmq9sbwd4=', '2024-02-25 20:56:26'),
(48, 'PT2', 'DT1', 'nECwk/4+Z1EbimzmRhXWIevHgKtLo3eIWRyh7z0XZSA=', '2024-02-25 20:57:22'),
(49, 'PT2', 'DT1', 'psQ0SvDJ1DFoIPmO3jnGmDhm1pesQiW/T2LFJJl853I=', '2024-02-25 20:57:32'),
(50, 'PT2', 'DT1', 'tOhlDyF37jL5TvqjPiDMQIPpG7nTABrXjVddt++0Sow=', '2024-02-25 20:57:43'),
(51, 'PT2', 'DT1', 'Ru3eio9h6+WF7g6mGCULFDmDVZgtMx2eU1kk17/f6Z8=', '2024-02-25 21:45:55'),
(52, 'PT2', 'DT1', 'p6feB0C7FSawm13SQf6DXmi7Hokk0cplGMpZ01YVjM0=', '2024-02-25 22:02:55'),
(53, 'PT2', 'DT1', 'TqIA8rodExTp1yd//MA1/skpgG9x/wiwIWkglraUHSs=', '2024-02-27 12:05:52'),
(54, 'PT2', 'DT1', 'zSnbnbyAqTYCcXBKLK7dqQcj3AcEcEC1kuqfJ51aig8=', '2025-03-08 11:55:55'),
(55, 'PT2', 'DT1', 'APtnftKfPcaxgdBB3+//WPzsIH5czsZcQYbfP0LPLJc=', '2025-03-08 11:56:26'),
(56, 'PT2', 'DT1', '4RyUP5HuRrowe6ZyiijydunLFXLGDtSms8gF5wlfgto=', '2025-03-08 11:56:37'),
(57, 'PT2', 'DT1', 'ww3YD1Yu6gvzwsVqdbou/HdOoHIFPshW+TIy6Oa1ToU=', '2025-03-08 11:56:49'),
(58, 'PT2', 'DT1', '81B7J12D4Q5XpafsnSuwhyRCsd6yqmUPG+uYPiGprc0=', '2025-03-08 12:21:09'),
(59, 'PT2', 'DT1', 'HZ8H8WjSiu2tb06Vq9teZmtlMLzZTuy21eFmPeZsqPc=', '2025-03-08 12:21:21'),
(60, 'PT1', 'DT1', 'fVq8yZibtFjpkywnPcdx2mrddHbHAtNmP70OgvWS8Xo=', '2025-04-09 19:46:07'),
(61, 'PT1', 'DT1', 'uwGILxKtl+dl1rV1XylIBQLKBSr1tTdER+DSdYY5tbE=', '2025-04-09 19:46:12'),
(62, 'PT1', 'DT1', 'cVcdJcHGLCejy7yIEHDwv8nGY8CA6dCRpq0I2OS4dNA=', '2025-04-09 19:46:20'),
(63, 'PT1', 'DT1', 'zvIi61BAhtpcslqg1H+ZMr12elaKETrGEl/i+Y5Q6hY=', '2025-04-09 19:46:32'),
(64, 'PT1', 'DT1', 'crkxAMHhkPVG289lSOCDhlTXNCD0D0gjT98pLKoR4/E=', '2025-04-09 19:46:43'),
(65, 'PT1', 'DT1', 's4wUeMqc8cKcamVkLm5fcCdePlqF2ekbTyaDQ7eIPss=', '2025-04-09 19:46:54'),
(66, 'PT1', 'DT1', 'W2tKenjpB7LJFVctFNTr5sFL0m+u/3rfu7Aw0YYfuGM=', '2025-04-09 19:47:05'),
(67, 'PT1', 'DT1', '2SNSpnxBieDQQJmRxOJjSpaTbQvKcvGyrQx3UyOQD0I=', '2025-04-09 19:47:16'),
(68, 'PT1', 'DT1', 'YesRm+fySXa4Q0BbXNfeE0D0sOI/j9/3BLOz2AiJiro=', '2025-04-09 19:47:27'),
(69, 'PT1', 'DT1', 'YoNxqKdh/dZfh1GxO+PsVPUeEcq+/vBnx0QCuYkpytk=', '2025-04-09 19:47:38'),
(70, 'PT1', 'DT1', 'T10hAnfjkNPrkR6obuHINfy67idnJWLhMHovxPxGiQc=', '2025-04-09 19:47:49'),
(71, 'PT1', 'DT1', 'sAyt2HNEmkDlAlXa6sWeg3+UUbMPkFaGjqVlZPge2gI=', '2025-04-09 19:48:00'),
(72, 'PT1', 'DT1', 'swr4sQrrCcaTSmr7//ZXqQzxW1LCqipL+GsGEhxwBCU=', '2025-04-09 19:48:11'),
(73, 'PT1', 'DT1', 'jarLoGUOJbzwsCIntXgkCwYkey5lM2ine9ObSwc9S8A=', '2025-04-09 19:48:22'),
(74, 'PT1', 'DT1', 'ZnLKmpjB0g5a9FG2I8FiA26rMvNIgAG7N6HZR32c3l8=', '2025-04-09 19:48:33'),
(75, 'PT1', 'DT1', 'j9uAF6g06OTRaSSXJ86o1Cc5eDSYe5VSSf1ocIYie8E=', '2025-04-09 19:48:44'),
(76, 'PT1', 'DT1', '33RiQx8CiOOt+Xkpe/3tmQMO9MgkFTgZnhGy9RVZ0is=', '2025-04-09 19:48:55'),
(77, 'PT1', 'DT1', 'qNK/qi+bEf+OnwIV6Fw8oLlQ41bsuvFjyVi7cDH+//Q=', '2025-04-09 19:49:06'),
(78, 'PT1', 'DT1', 'DZP8UrDANrdoADY86ciB7h9EaCXbqbNR2tubG+DXqmA=', '2025-04-09 19:49:16'),
(79, 'PT1', 'DT1', 'fIhYb9bElhOr6WbGcpEFq7l7jyv39HdA39vUe1cAEOk=', '2025-04-09 19:49:27'),
(80, 'PT1', 'DT1', 'GIYeAT2IUIQLG0NToV7HxwKj/Eef9i5DzP4ZooUEIt4=', '2025-04-09 19:49:38');

-- --------------------------------------------------------

--
-- Table structure for table `hc_share`
--

CREATE TABLE `hc_share` (
  `id` int(11) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `fid` int(11) NOT NULL,
  `fname` varchar(100) NOT NULL,
  `doctor` varchar(20) NOT NULL,
  `rdate` varchar(20) NOT NULL,
  `share_key` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hc_share`
--


-- --------------------------------------------------------

--
-- Table structure for table `hc_share2`
--

CREATE TABLE `hc_share2` (
  `id` int(11) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `fid` int(11) NOT NULL,
  `fname` varchar(100) NOT NULL,
  `staff` varchar(20) NOT NULL,
  `rdate` varchar(20) NOT NULL,
  `share_key` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hc_share2`
--

INSERT INTO `hc_share2` (`id`, `uname`, `fid`, `fname`, `staff`, `rdate`, `share_key`) VALUES
(1, 'dinesh', 2, 'F2adata_leaf.txt', 'ST1', '10-06-2022', '');

-- --------------------------------------------------------

--
-- Table structure for table `hc_share3`
--

CREATE TABLE `hc_share3` (
  `id` int(11) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `doctor` varchar(20) NOT NULL,
  `rdate` varchar(20) NOT NULL,
  `share_key` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hc_share3`
--

INSERT INTO `hc_share3` (`id`, `uname`, `doctor`, `rdate`, `share_key`) VALUES
(1, 'PT1', 'DT1', '09-12-2023', ''),
(2, 'PT2', 'DT1', '25-02-2024', '952ffff8');

-- --------------------------------------------------------

--
-- Table structure for table `hc_share4`
--

CREATE TABLE `hc_share4` (
  `id` int(11) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `staff` varchar(20) NOT NULL,
  `rdate` varchar(20) NOT NULL,
  `share_key` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hc_share4`
--

INSERT INTO `hc_share4` (`id`, `uname`, `staff`, `rdate`, `share_key`) VALUES
(1, 'PT1', 'ST1', '09-12-2023', ''),
(2, 'PT2', 'ST1', '25-02-2024', 'fda40f77');

-- --------------------------------------------------------

--
-- Table structure for table `hc_share5`
--

CREATE TABLE `hc_share5` (
  `id` int(11) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `doctor` varchar(20) NOT NULL,
  `rdate` varchar(20) NOT NULL,
  `share_key` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hc_share5`
--

INSERT INTO `hc_share5` (`id`, `uname`, `doctor`, `rdate`, `share_key`) VALUES
(2, 'PT2', 'DT1', '25-02-2024', '');

-- --------------------------------------------------------

--
-- Table structure for table `hc_share6`
--

CREATE TABLE `hc_share6` (
  `id` int(11) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `staff` varchar(20) NOT NULL,
  `rdate` varchar(20) NOT NULL,
  `share_key` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hc_share6`
--


-- --------------------------------------------------------

--
-- Table structure for table `hc_staff`
--

CREATE TABLE `hc_staff` (
  `id` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `mobile` bigint(20) NOT NULL,
  `email` varchar(40) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `pass` varchar(20) NOT NULL,
  `hname` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hc_staff`
--

INSERT INTO `hc_staff` (`id`, `name`, `mobile`, `email`, `uname`, `pass`, `hname`) VALUES
(1, 'Nisha', 7890211654, 'nisha@gmail.com', 'ST1', '1234', 'apollo');

-- --------------------------------------------------------

--
-- Table structure for table `suggest`
--

CREATE TABLE `suggest` (
  `id` int(11) NOT NULL,
  `pid` varchar(20) NOT NULL,
  `suggestion` varchar(100) NOT NULL,
  `prescription` varchar(100) NOT NULL,
  `rdate` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `suggest`
--


