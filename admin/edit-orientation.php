<?php
session_start();
error_reporting(0);
include('includes/config.php');
if(strlen($_SESSION['alogin'])==0)
	{	
header('location:index.php');
}
else{ 

if(isset($_POST['submit']))
  {
$orientationTitle=$_POST['orientationTitle'];
// $qty=$_POST['qty'];
$Priceorientation=$_POST['Priceorientation'];
$orientationBrand=$_POST['orientationBrand']; 

$id=intval($_GET['id']);



$sql="update tblorientation set orientationTitle=:orientationTitle,Priceorientation=:Priceorientation ,orientationBrand=:orientationBrand where id=:id ";
$query = $dbh->prepare($sql);
$query->bindParam(':orientationTitle',$orientationTitle,PDO::PARAM_STR);
// $query->bindParam(':qty',$qty,PDO::PARAM_INT);
$query->bindParam(':Priceorientation',$Priceorientation,PDO::PARAM_INT);
$query->bindParam(':orientationBrand',$orientationBrand,PDO::PARAM_INT);  
$query->bindParam(':id',$id,PDO::PARAM_INT);
$query->execute();
// echo'<pre>';
 
// print_r($_POST);
// die(); 

$msg="Data updated successfully";

}


	?>
<!doctype html>
<html lang="en" class="no-js">

<head>
	<meta charset="UTF-8">
	<meta http-equiv="X-UA-Compatible" content="IE=edge">
	<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
	<meta name="description" content="">
	<meta name="author" content="">
	<meta name="theme-color" content="#3e454c">
	
	<title>FM SIMBI | Admin Edit orientation Info</title>

	<!-- Font awesome -->
	<link rel="stylesheet" href="css/font-awesome.min.css">
	<!-- Sandstone Bootstrap CSS -->
	<link rel="stylesheet" href="css/bootstrap.min.css">
	<!-- Bootstrap Datatables -->
	<link rel="stylesheet" href="css/dataTables.bootstrap.min.css">
	<!-- Bootstrap social button library -->
	<link rel="stylesheet" href="css/bootstrap-social.css">
	<!-- Bootstrap select -->
	<link rel="stylesheet" href="css/bootstrap-select.css">
	<!-- Bootstrap file input -->
	<link rel="stylesheet" href="css/fileinput.min.css">
	<!-- Awesome Bootstrap checkbox -->
	<link rel="stylesheet" href="css/awesome-bootstrap-checkbox.css">
	<!-- Admin Stye -->
	<link rel="stylesheet" href="css/style.css">
	<style>
		.errorWrap {
    padding: 10px;
    margin: 0 0 20px 0;
    background: #fff;
    border-left: 4px solid #dd3d36;
    -webkit-box-shadow: 0 1px 1px 0 rgba(0,0,0,.1);
    box-shadow: 0 1px 1px 0 rgba(0,0,0,.1);
}
.succWrap{
    padding: 10px;
    margin: 0 0 20px 0;
    background: #fff;
    border-left: 4px solid #5cb85c;
    -webkit-box-shadow: 0 1px 1px 0 rgba(0,0,0,.1);
    box-shadow: 0 1px 1px 0 rgba(0,0,0,.1);
}
		</style>
</head>

<body>
	<?php include('includes/header.php');?>
	<div class="ts-main-content">
	<?php include('includes/leftbar.php');?>
		<div class="content-wrapper">
			<div class="container-fluid">

				<div class="row">
					<div class="col-md-12">
					
						<h2 class="page-title">Edit orientation</h2>

						<div class="row">
							<div class="col-md-12">
								<div class="panel panel-default">
									<div class="panel-heading">Basic Info</div>
									<div class="panel-body">
<?php if($msg){?><div class="succWrap"><strong>SUCCESS</strong>:<?php echo htmlentities($msg); ?> </div><?php } ?>
<?php 
$id=intval($_GET['id']);
$sql ="SELECT tblorientation.*,tblorientationbrand.BrandName,tblorientationbrand.id as bid from tblorientation join tblorientationbrand on tblorientationbrand.id=tblorientation.orientationBrand where tblorientation.id=:id";
$query = $dbh -> prepare($sql);
$query-> bindParam(':id', $id, PDO::PARAM_STR);
$query->execute();
$results=$query->fetchAll(PDO::FETCH_OBJ);
$cnt=1;
if($query->rowCount() > 0)
{
foreach($results as $result)
{	?>

<form method="post" class="form-horizontal" enctype="multipart/form-data">
<div class="form-group">
<label class="col-sm-2 control-label">orientation Title<span style="color:red">*</span></label>
<div class="col-sm-4">
<input type="text" name="orientationTitle" class="form-control" value="<?php echo htmlentities($result->orientationTitle)?>" required>
</div>
<label class="col-sm-2 control-label">Select Service<span style="color:red">*</span></label>
<div class="col-sm-4">
<select class="selectpicker" name="orientationBrand" required>
<option value="<?php echo htmlentities($result->bid);?>"><?php echo htmlentities($bdname=$result->BrandName); ?> </option>
<?php $ret="select id,BrandName from tblorientationbrand";
$query= $dbh -> prepare($ret);
//$query->bindParam(':id',$id, PDO::PARAM_STR);
$query-> execute();
$resultss = $query -> fetchAll(PDO::FETCH_OBJ);
if($query -> rowCount() > 0)
{
foreach($resultss as $results)
{
if($results->BrandName==$bdname)
{
continue;
} else{
?>
<option value="<?php echo htmlentities($results->id);?>"><?php echo htmlentities($results->BrandName);?></option>
<?php }}} ?>

</select>
</div>
</div>
											
<div class="hr-dashed"></div>
 

<div class="form-group">
<label class="col-sm-2 control-label">Price<span style="color:red">*</span></label>
<div class="col-sm-4">
<input type="text" name="Priceorientation" class="form-control" value="<?php echo htmlentities($result->Priceorientation);?>" required>
</div>
<!-- <div class="form-group">
<label class="col-sm-2 control-label">Quantity<span style="color:red">*</span></label>
<div class="col-sm-2">
<input type="number" name="qty" class="form-control" value="<?php echo htmlentities($result->qty);?>" required>
</div>
 
</div> -->

 
</div>
<div class="hr-dashed"></div>								
<div class="form-group">
<div class="col-sm-12">
<h4><b>orientation Images</b></h4>
</div>
</div>


<div class="form-group">
<div class="col-sm-4">
Image 1 <img src="img/orientation/<?php echo htmlentities($result->orientationimages1);?>" width="300" height="200" style="border:solid 1px #000">
<a href="changeorientationimages1.php?imgid=<?php echo htmlentities($result->id)?>">Change Image 1</a>
</div>
<div class="col-sm-4">
Image 2<img src="img/orientation/<?php echo htmlentities($result->orientationimages2);?>" width="300" height="200" style="border:solid 1px #000">
<a href="changeorientationimages2.php?imgid=<?php echo htmlentities($result->id)?>">Change Image 2</a>
</div>
<div class="col-sm-4">
Image 3<img src="img/orientation/<?php echo htmlentities($result->orientationimages3);?>" width="300" height="200" style="border:solid 1px #000">
<a href="changeorientationimages3.php?imgid=<?php echo htmlentities($result->id)?>">Change Image 3</a>
</div>
 <div class="col-sm-4">
Image 4<img src="img/orientation/<?php echo htmlentities($result->orientationimages4);?>" width="300" height="200" style="border:solid 1px #000">
<a href="changeorientationimages4.php?imgid=<?php echo htmlentities($result->id)?>">Change Image 4</a>
</div>
<?php } } ?>
<div class="form-group">
 
 
<div class="hr-dashed"></div>									
</div>
</div>
</div>
</div>
	
							

<div class="row">
<div class="col-md-12">
<div class="panel panel-default">
<div class="panel-heading">...</div>
<div class="panel-body">

 



											<div class="form-group">
												<div class="col-sm-8 col-sm-offset-2" >
													
<button class="btn btn-primary" name="submit" type="submit" style="margin-top:4%">Save changes</button>
												</div>
											</div>

										</form>
									</div>
								</div>
							</div>
						</div>
						
					

					</div>
				</div>
				
			

			</div>
		</div>
	</div>

	<!-- Loading Scripts -->
	<script src="js/jquery.min.js"></script>
	<script src="js/bootstrap-select.min.js"></script>
	<script src="js/bootstrap.min.js"></script>
	<script src="js/jquery.dataTables.min.js"></script>
	<script src="js/dataTables.bootstrap.min.js"></script>
	<script src="js/Chart.min.js"></script>
	<script src="js/fileinput.js"></script>
	<script src="js/chartData.js"></script>
	<script src="js/main.js"></script>
</body>
</html>
<?php } ?>