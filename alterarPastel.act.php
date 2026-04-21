<?php
require './includes/connects.php';

@session_start();
extract($_POST);
extract($_FILES);

$destino = $destinoAtual;
if($foto['size'] > 0){
    if($destino == ""){
        $destino = "./imgs/".md5(time().$foto['size']).".jpg";
    }
    move_uploaded_file($foto['tmp_name'],$destino);
}

if(mysqli_query($con, "UPDATE `bd_pastel` SET 
    `sabor_pastel`= '$sabor_pastel',
    `preco` ='$preco',
    `imagem` = '$destino' WHERE `codigo_pastel` = '$codigo';")){

        $msg = "<p class=msgSucesso>Registro alterado com sucesso</p>!";
}else{
    $msg = "<p class=msgErro>Erro ao alterar o registro</p>!";
}

$_SESSION['msg'] = $msg;
header("location:alterarPastel.php?cod=$codigo");