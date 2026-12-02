// Definition size of housing
// **************************

//display size
length =160;
width      = 80;    
backheight = 29; //30 to fit inside box

//otuer box pillars
outerboxx=160;
outerboxy=90;
outerboxmidx=178;

//walls
backwall = 1.8;
wall = 1.8;

//corner pillars
corneroffset = 5;

//display holes
holex = 17;
holey = 7.5;
holew = 125;
holeh = 65;

//pcb holes
pcbw = 84;
pcbh = 63;
pcboffsx = 10;
pcboffsy = 1;
pcbheight      = 5; //pcb standoff

//display rear cutout
cutoutlength = 169;
cutoutwidth = 103;




//Definition of circle angular resolution
resol        = 64;           // Identical to housing !!!



difference () {
    
    union() {

    translate ([-wall,-wall,0]) cube([cutoutlength+wall*2,cutoutwidth+wall*2,backheight]); //back
       
        
    }

    translate ([0,0,0]) cube([cutoutlength,cutoutwidth,backheight]); //display hole

    //slope cutoff
    translate ([-wall*2,-wall*2-20,-8]) rotate([-7,0,0]) cube([cutoutlength+wall*4,cutoutwidth+wall*2+20,backheight]); 

//cable hole
    translate ([cutoutwidth+50,cutoutlength-80,backheight-15]) cube([25,4,15]); 
       
    
    //box mount holes
    /*
    translate ([0,-(outerboxy/2-width/2),0]) cylinder (h=backheight+2, r=2, $fn=resol);
    translate ([outerboxx,-(outerboxy/2-width/2),0]) cylinder (h=backheight+2, r=2, $fn=resol);
    translate ([0,outerboxy/2+width/2,0]) cylinder (h=backheight+2, r=2, $fn=resol);
    translate ([outerboxx,outerboxy/2+width/2,0]) cylinder (h=backheight+2, r=2, $fn=resol);

    translate ([length/2-outerboxmidx/2,width/2,0]) cylinder (h=backheight+2, r=2, $fn=resol);
    translate ([length/2+outerboxmidx/2,width/2,0]) cylinder (h=backheight+2, r=2, $fn=resol);
    */

}
//bottom face
translate ([-wall,-2,17]) rotate([-7,0,0]) cube([cutoutlength+wall*2,cutoutwidth+wall*2+1,wall]); 



//the connector, for testing
/*
translate ([7,52,backheight-11]) cube([20,35,11]); 
translate ([7,0,backheight-10]) cube([10,10,10]); */

//supports
translate ([0,cutoutwidth-5,backheight-10-14]) cube([cutoutlength,5,14]); 
translate ([0,0,backheight-10-2]) cube([cutoutlength,5,2]); 

