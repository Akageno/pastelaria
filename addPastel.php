<?php include("./includes/head.php"); ?>
<?php include("./includes/menu.php"); ?>

<form action="addPastel.act.php" method="post" enctype="multipart/form-data">
    <p>Sabor do pastel</p>
    <p><input type="text" name="sabor_pastel" id=""></p>
    <p>Preço do pastel</p>
    <p><input type="number" name="preco" step="0.01"></p>
    <p>Imagem do Pastel</p>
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