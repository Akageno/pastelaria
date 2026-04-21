function excluir (codigo){
    resp = confirm("Confirma excluir o registro"+codigo+"?")

    if(resp == true){
        $.ajax({
            type: "post",
            url: "excluir.php",
            data: {codigo:cod},
            success: function (response) {
                console.log(response);
                window.location.reload();
            }
        });
    }
}


function pesquisar(texto){
    if(texto != ""){
        $.ajax({
            type: "post",
            url: "pesquisarPastel.act.php",
            data: {str:texto},
            success: function (response) {
                $('#resultados').html(response);
            }
        });
    }
    if(texto == ""){
        location.reload("pesquisarPastel.php");
    }
   
}