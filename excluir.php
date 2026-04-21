<?php
    require_once('./includes/connects.php');

    if(isset($_GET['cod'])){
        $cod = $_GET['cod'];

        if(mysqli_query($con, "DELETE FROM `bd_pastel` WHERE `codigo_pastel` = '$cod'")){
            echo "Registro excluido com sucesso!";
        } else {
            echo "Erro ao excluir o registro";
        }
    } else {
        echo "Código não informado!";
    }

    @session_start();
    $_SESSION['msg'] = "<p class=msgSucesso>Registro excluido com sucesso</p>";
?>
