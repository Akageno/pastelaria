<div class="topo">
    <a href="index.php"><img src="imgs/logo.png" alt=""></a>
    <ul class="menu">
        <a href="index.php"><li>Início</li></a>
        <a href="addPastel.php"><li>Adicionar Sabores</li></a>
        <a href="addUser.php"><li>Adicionar Usuário</li></a>
        <a href="listarPastel.php"><li>Sabores</li></a>
        <a href="pesquisarPastel.php"><li>Pesquisar Sabores</li></a>
        <a href="#"><li>Contato</li></a>
        <?php
        
            @session_start();
            if(isset($_SESSION['logado']) && $_SESSION['logado'] == true){
                echo "<a href=#><li><img src=$_SESSION[foto] class=userIcon></li></a>";
                echo "<a href=#><li>$_SESSION[nome]</li></a>";
                echo "<a href=\"logoff.php\"><li>Sair</li></a>";
            }else{
                echo "<a href=\"login.php\"><li>Entrar</li></a>";
            }
        
        ?>

    </ul>
</div>
