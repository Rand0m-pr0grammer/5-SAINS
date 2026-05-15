<?php
#KEKALKAN SETUP INI 
#SET TIME ZONE WAKTU 
date_default_timezone_set("Asia/Kuala_Lumpur");
$tarikhKini=date("Y-m-d");
$masaKini=date("H:i:s");
#SETTING DATABASE
$host="localhost";
$user="root";

#UBAH DI SINI NAMA DB
$db="hadir2";
$password="";

#SAMBUNGAN PANGKALAN DATA 
$con= mysqli_connect($host,$user,$password,$db);

#PAPARAN MSG JIKA SAMBUNGAN GAGAL
if(mysqli_connect_errno()){
echo"Database tidak berhubung!:".mysqli_connect_error();
}

#UBAH DI SINI UNTUK TETAPAN SISTEM
$namasys= "5 SAINS MENUJU KEJAYAAN";
$namasys1= "SISTEM KEHADIRAN KELAS TAMBAHAN 5 SAINS";
$motto="SENTIASA GEMILANG";
?>