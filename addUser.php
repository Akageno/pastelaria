<?php include("./includes/head.php"); ?>
<?php include("./includes/menu.php"); ?>

<form action="addUser.act.php" method="post" enctype="multipart/form-data">
    <p>Nome</p>
    <p><input type="text" name="nomeUser"></p>
    <p>Email</p>
    <p><input type="email" name="email"></p>
    <p>Senha</p>
    <p><input type="password" name="senha"></p>
    <p>Imagem do Usuário</p>
    <p><input type="file" name="foto" id=""></p>
    <p><input type="submit" value="Enviar"></p>
</form>

<?php   

    @session_start();
    if(isset($_SESSION['msg'])){
        echo $_SESSION['msg'];
        unset($_SESSION['msg']);
    }
?>

<script src="./includes/app.js"></script>