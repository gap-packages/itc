#
# Run the tests of ITC, which work only in XGAP. Read this file with XGAP:
#
#   xgap -G <gap> -- --quitonbreak tst/run.g
#
# XGAP shows GAP's output in its window and does not pass on its exit
# status, so the results go to the files `itc-tst.log' and `itc-tst.status'
# in the current directory.
#
LogTo( "itc-tst.log" );
LoadPackage( "xgap" );
LoadPackage( "itc" );
res := TestDirectory( DirectoriesPackageLibrary( "itc", "tst" ),
           rec( testOptions := rec( compareFunction := "uptowhitespace" ) ) );
LogTo();
PrintTo( "itc-tst.status", res, "\n" );
QUIT_GAP( 0 );
