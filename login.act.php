<?php

    @session_start();
    extract($_POST);
    require('./includes/connects.php');
    $destino = "";
    $msg = "";

    $usuario = mysqli_query($con, "Select * from `tb_user` where `email` =  '$email'");
        if($usuario->num_rows == 1){
            //existe usuario
            $usuario =  mysqli_fetch_assoc($usuario);
            //var_dump($usuario);
            if(password_verify($senha,$usuario['senha'])){
                //senha correta
                $_SESSION['logado'] = true;
                $_SESSION['nome'] = $usuario['nome'];
                $_SESSION['email'] = $usuario['email'];
                $_SESSION['foto'] = $usuario['foto'];
                $destino = "location:listarPastel.php";
            }else{
                //senha incorreta
                $destino = "location:login.php";
                $msg = "<p class=erro>Erro</p>";
            }


        }else{
            //email não encontrado
            $destino = "location:login.php";
            $msg = "<p class = erro>Email não encontrado fiot!</p>";
        }

        $_SESSION['msg'] = $msg;

        header($destino);