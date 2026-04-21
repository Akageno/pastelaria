<?php
require("./includes/connects.php");
extract($_POST);
extract($_FILES);
$msg = "";
$destino = "./imgs/".md5(time().$foto['size']).".jpg";

@session_start();

    if(move_uploaded_file($foto['tmp_name'],$destino)){
        if(mysqli_query($con, "INSERT INTO `bd_pastel` 
        (`codigo_pastel`, `sabor_pastel`, `preco`, `imagem`) VALUES
        (NULL, '$sabor_pastel', '$preco', '$destino');")){
            $msg = "<p class=sucesso>Pastel cadastrado no banco de dados</p>";
        }else{
            $msg = "<p class=falha>Erro ao cadastrar o pastel no banco de dados</p>";
        }
    }else{
        $msg = "<p class=falha>Erro ao fazer o upload da imagem</p>";
    }


$_SESSION['msg'] = $msg;
header("location:addPastel.php");