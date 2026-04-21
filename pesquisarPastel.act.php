<?php
    extract($_POST);
    require('./includes/head.php');
    require('./includes/connects.php');
    
    $pastels = mysqli_query($con, "Select * from `bd_pastel` where `sabor_pastel` like '%$str%'");
    echo"<div class=cards>";
    while($pastel = mysqli_fetch_assoc($pastels)){
        echo"<div>";
        echo"<img src=$pastel[imagem]>";
        echo"<p>Sabor: $pastel[sabor_pastel]</p>";
        echo"<p>Preço: $pastel[preco]</p>";
        echo"<a href=javascript:excluir($pastel[codigo_pastel])>Excluir</a>";
        echo"<a href=alterarPastel.php?cod=$pastel[codigo_pastel]>Alterar</a>";
        echo"</div>";
    }

    echo"</div>";

?>

<script src="./includes/app.js"></script>