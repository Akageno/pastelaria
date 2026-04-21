<?php

    extract($_POST);
    extract($_FILES);

    @session_start();

    require_once './includes/connects.php';

    $busca = mysqli_query($con, "Select * from `tb_user` where `email` = '$email'");

    if($busca ->num_rows == 0){
        $destino = "./imgUser/".md5(time().$foto['size']).".jpg";
        move_uploaded_file($foto['tmp_name'],$destino);

        $senha = password_hash($senha,PASSWORD_DEFAULT);

        mysqli_query($con, 
        "Insert into `tb_user` 
        (`codigo` ,
         `nome` , 
         `email`, 
         `senha`, 
         `foto`) Values 
        (null , 
        '$nomeUser' , 
        '$email' , 
        '$senha', 
        '$destino')"
    );
        $msg = "<p class=msgSucesso>Usuáiro cadastrado com sucesso</p>!";
    }else{
        $msg = "<p class=msgSucesso>Erro! Email já registrado!</p>";
    }

    $_SESSION['msg'] = $msg;

    header("location:addUser.php");