<?php include("./includes/head.php"); ?>
<?php include("./includes/menu.php"); ?>

<?php   

    @session_start();
    if(isset($_SESSION['msg'])){
        echo $_SESSION['msg'];
        unset($_SESSION['msg']);
    }

    extract($_GET);
    require_once './includes/connects.php';
    $pastel = mysqli_query($con,"Select * from `bd_pastel` where `codigo_pastel` = '$cod'");
    $pastel = mysqli_fetch_assoc($pastel);

?>

<form action="alterarPastel.act.php" method="post" enctype="multipart/form-data">
    <input type="hidden" name="codigo" value="<?php echo $pastel['codigo_pastel']; ?> ">
    <input type="hidden" name="destinoAtual" value="<?php echo $pastel['imagem']; ?> ">
    <p>Sabor do pastel</p>
    <p><input type="text" name="sabor_pastel" value="<?php echo $pastel['sabor_pastel']; ?>"></p>
    <p>Preço do pastel</p>
    <p><input type="number" name="preco" step="0.01" value="<?php echo $pastel['preco'];?>"></p>
    <div class="cards"><div><img src="<?php echo $pastel['imagem']; ?>" alt=""></div></div>
    <p>Imagem do Pastel</p>
    <p><input type="file" name="foto" id="idFoto"></p>
    <p><input type="submit" value="Enviar"></p>
</form>

<script src="./includes/app.js"></script>