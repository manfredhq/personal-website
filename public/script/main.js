var background = document.querySelector('#bg_dl');
var link = document.querySelector('#linkquery');
link.addEventListener("mouseover", mouseOver);
link.addEventListener("mouseout", mouseOut);

function mouseOver(){
    background.className = "bg_dl2";
}

function mouseOut(){
    background.className = "bg_dl";
}