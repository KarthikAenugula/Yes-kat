We need to upgrade Photon from 4.1.5 to 4.1.7 in the assigned repositories.

While making these changes, please ensure that we don't explicitly mention dependency versions in the pom.xml wherever those dependencies are managed by Photon. Remove the explicit versions and run the Maven build locally. If any dependency is not managed by Photon and the build fails due to a missing dependency version, retain the explicit version only for that dependency.
