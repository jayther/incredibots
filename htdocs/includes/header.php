<?php
	function StartBox($fullWidth)
	{
?>
		<table border="0" cellspacing="0" cellpadding="0" align="center" valign="top" <?php if ($fullWidth) { ?>width="100%"<?php } ?>>
				<tr>
					<td background="/images/linebox_corner_TL.gif" width="9" height="8"></td>
					<td background="/images/linebox_horiz_top.gif" height="8"></td>
					<td background="/images/linebox_corner_TR.gif" width="9" height="8"></td>
				</tr>
				<tr>
					<td background="/images/linebox_vert_left.gif" width="9"></td>
					<td background="/images/bg_colour.gif">
<?php
	}
	
	function EndBox()
	{
?>
					</td>
					<td background="/images/linebox_vert_right.gif" width="9"></td>
				</tr>
				<tr>
					<td background="/images/linebox_corner_BL.gif" width="9" height="8"></td>
					<td background="/images/linebox_horiz_bot.gif" height="8"></td>
					<td background="/images/linebox_corner_BR.gif" width="9" height="8"></td>
				</tr>
			</table>
<?php
	}
	
?>
<html>
	<head>
		<title>IncrediBots - <?php 
					if ($pageTitle != '') echo($pageTitle);
					else if ($pagenum == 1) echo('Online Robot Physics Game!');
					else if ($pagenum == 2) echo('Help');
					else if ($pagenum == 3) echo('About');
					else if ($pagenum == 4) echo('User Profile');
				   ?></title>
		<link rel="shortcut icon" type="image/x-icon" href="/favicon.ico" />
		<link rel="icon" type="image/x-icon" href="/favicon.ico" />
		<link href="/new_style.css" type="text/css" rel="stylesheet">
		<script src="/rollover.js" type="text/javascript"></script>
		<style> table tr td { vertical-align:top; }</style>
	</head>
	<body bgcolor="#FFFFFF" text="#000000" link="#0000FF" vlink="#0000FF" alink="#0000FF">
		<div align="center">
			<table border="0" cellspacing="0" cellpadding="0" align="center" valign="top" width="1015">
				<tr align="left">
					<td><a href="/" title="IncrediBots"><img src="/images/main_topleft.gif" width="228" height="79" border="0"></a><a href="/" title="IncrediBots"><img src="/images/tab_A.gif" width="126" height="79" border="0" class="imgover" alt="IncrediBots"></a><a href="http://incredibots.com/forums/viewforum.php?f=16" title="Help"><img src="/images/tab_B.gif" width="126" height="79" border="0" class="imgover" alt="Instructions"></a><a href="/" title="More Games"><img src="/images/tab_C.gif" width="125" height="79" border="0" class="imgover" alt="More Games"></a><a href="/about.php" title="About IncrediBots"><img src="/images/tab_D.gif" width="125" height="79" border="0" class="imgover" alt="About IncrediBots"></a><a href="/forums/" title="Forums"><img src="/images/tab_E.gif" width="126" height="79" border="0" class="imgover" alt="Forums"></a><img src="/images/main_topright.gif" width="59" height="79" border="0"></td>
				</tr>
				<tr>
					<td><table border="0" cellspacing="0" cellpadding="0" align="center" valign="top">
							<tr>
								<td background="/images/main_tile_left.gif" width="31">&nbsp;</td>
								<td background="/images/bg_colour.gif" width="857"><table width="100%" border="0" cellspacing="0" cellpadding="0" align="center" valign="top" background="/images/bg_colour.gif">
										<tr>
											<td width="30">&nbsp;</td>
											<td width="*" align="left" valign="top">