<?php include("./includes/head.php"); ?>
<?php include("./includes/menu.php"); ?>

<form action="login.act.php" method="post" enctype="multipart/form-data">
    <p>
        Email
    </p>
    <p>
        <input type="email" name="email">
    </p>
    <p>
        Senha
    </p>
    <p>
        <input type="password" name="senha">
    </p>
    <p>
        <input type="submit" value="Enviar">
    </p>
</form>

<?php   

    @session_start();
    if(isset($_SESSION['msg'])){
        echo $_SESSION['msg'];
        unset($_SESSION['msg']);
    }
?>

<script src="./includes/app.js"></script>