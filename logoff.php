<?php
    @session_start();
        $_SESSION['logado'] == FALSE;
        unset($_SESSION['logado']);
        session_destroy();
        header("location:login.php");