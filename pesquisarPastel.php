<?php   require('./includes/head.php'); ?>
<?php   require('./includes/menu.php'); ?>

<?php
   @session_start();
   if(isset($_SESSION['msg'])){
    echo $_SESSION['msg'];
    unset($_SESSION['msg']);
   }
?>

<p class="central">
&#x1F50D<input type="text" onkeyup="pesquisar(this.value)">
</p>

<div id="resultados"></div>
<script src="./includes/app.js"></script>