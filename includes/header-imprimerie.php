
<header>
  <div class="default-header">
    <div class="container">
      <div class="row">
        <div class="col-sm-3 col-md-2">
          <div class="logo"> <a href="index.php"><img  style="width:80px;height:50px;" src="assets/images/fmsimbi.png" alt="image"/></a> </div>
        </div>
        <div class="col-sm-9 col-md-10">
          <div class="header_info">
         <?php
         $sql = "SELECT EmailId,ContactNo from tblcontactusinfo";
$query = $dbh -> prepare($sql);
$query->execute();
$results=$query->fetchAll(PDO::FETCH_OBJ);
foreach ($results as $result) {
$email=$result->EmailId;
$contactno=$result->ContactNo;
}
?>   

            <div class="header_widgets">
              <div class="circle_icon"> <i class="fa fa-envelope" aria-hidden="true"></i> </div>
              <p class="uppercase_text">Pour obtenir de l'aide. : </p>
              <a href="mailto:<?php echo htmlentities($email);?>"><?php echo htmlentities($email);?></a> </div>
            <div class="header_widgets">
              <div class="circle_icon"> <i class="fa fa-phone" aria-hidden="true"></i> </div>
              <p class="uppercase_text">Service d'assistance:</p>
              <a href="tel:<?php echo htmlentities($contactno);?>"><?php echo htmlentities($contactno);?></a> </div>
            <div class="social-follow">
            
            </div>
   <?php   if(strlen($_SESSION['login'])==0)
	{	
?>
 <div class="login_btn"> <a href="#loginform" class="btn btn-xs uppercase" data-toggle="modal" data-dismiss="modal">Connexion / Inscription</a> </div>
<?php }
else{ 

echo "<strong>FOURNITURES MARCHANDISES SIMBI</strong>";
 } ?>
          </div>
        </div>
      </div>
    </div>
  </div>
  
  <!-- Navigation -->
  <nav id="navigation_bar" class="navbar navbar-default">
    <div class="container">
      <div class="navbar-header">
        <button id="menu_slide" data-target="#navigation" aria-expanded="false" data-toggle="collapse" class="navbar-toggle collapsed" type="button"> <span class="sr-only">Toggle navigation</span> <span class="icon-bar"></span> <span class="icon-bar"></span> <span class="icon-bar"></span> </button>
      </div>
      <div class="header_wrap">
      <div class="collapse navbar-collapse" id="navigation">
        <ul class="nav navbar-nav">
          <li><a href="index.php">Accueil</a>    </li>
          	 
          <!-- <li><a href="page.php?type=aboutus">À propos de nous</a></li> -->
          <li><a href="car-ordre-listing.php">Location Véhicule</a> </li>
          <li><a href="materials-ordre-listing.php">Location Materiels</a> </li>
          <li><a href="caterer-ordre-listing.php">Traiteurs</a> </li>
          <li><a href="funeral-ordre-listing.php">Pompe Funèbres</a> </li>
          <li><a href="imprimerie-ordre-listing.php">Imprimeries</a> </li>
          <li><a href="flat-cash-ordre-listing.php">Flat Cash</a> </li>
          <li><a href="marketing-ordre-listing.php">Marketing</a> </li>
          
          <!-- <li><a href="page.php?type=faqs">FAQs</a></li> -->
          <!-- <li><a href="contact-us.php">Contactez-nous</a></li> -->

        </ul>
      </div>
        <div class="user_login">
          <ul>
            <li class="dropdown"> <a href="#" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false"><i class="fa fa-user-circle" aria-hidden="true"></i> 
<?php 
$email=$_SESSION['login'];
$sql ="SELECT FullName FROM tblusers WHERE EmailId=:email ";
$query= $dbh -> prepare($sql);
$query-> bindParam(':email', $email, PDO::PARAM_STR);
$query-> execute();
$results=$query->fetchAll(PDO::FETCH_OBJ);
if($query->rowCount() > 0)
{
foreach($results as $result)
	{

	 echo htmlentities($result->FullName); }}?>
   <i class="fa fa-angle-down" aria-hidden="true"></i></a>
              <ul class="dropdown-menu">
           <?php if($_SESSION['login']){?>
            <li><a href="profile-imprimerie.php">Paramètres du profil</a></li>
              <li><a href="update-password-material.php">Mettre à jour le mot de passe</a></li>
            <li><a href="my-booking-material.php">Ma réservation</a></li>
            <li><a href="post-testimonial.php">Publier un témoignage</a></li>
          <li><a href="my-testimonials.php">Mon témoignage</a></li>
            <li><a href="logout.php">Se déconnecter</a></li>
            <?php } ?>
          </ul>
            </li>
          </ul>
          
        </div>
        <div class="collapse navbar-collapse" id="navigation">
        <ul class="nav navbar-nav"> 
          	 
          <!-- <li><a href="page.php?type=aboutus">À propos de nous</a></li> -->
        
          <li><a href="orientation-ordre-listing.php">Facilitation d’orientation</a> </li>
          <li><a href="traduction-ordre-listing.php">Interprétation&traduction</a> </li>
          <li><a href="coaching-ordre-listing.php">Coaching</a> </li>
            <li><a href="uzaonline-ordre-listing.php">Uza Online</a> </li>
          <!-- <li><a href="page.php?type=faqs">FAQs</a></li> -->
          <!-- <li><a href="contact-us.php">Contactez-nous</a></li> -->

        </ul>
      </div>
       <div class="header_search">
          <div id="search_toggle"><i class="fa fa-search" aria-hidden="true"></i></div>
          <form action="search-imprimerie.php" method="post" id="header-search-form">
            <input type="text" placeholder="Search..." name="searchdata" class="form-control" required="true">
            <button type="submit"><i class="fa fa-search" aria-hidden="true"></i></button>
          </form>
        </div> 
      </div>
    </div>
  </nav>
  <!-- Navigation end --> 
  
</header>