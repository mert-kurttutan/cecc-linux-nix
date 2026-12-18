{
  lib,
  stdenv,
  kernel,
  kernelModuleMakeFlags,
  src,
}:

stdenv.mkDerivation {
  pname = "casper-wmi";
  version = "0.1";

  inherit src;

  nativeBuildInputs = kernel.moduleBuildDependencies;

  buildPhase = ''
    runHook preBuild
    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$PWD modules
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build \
      M=$PWD \
      ${lib.escapeShellArgs kernelModuleMakeFlags} \
      INSTALL_MOD_PATH="$out" \
      INSTALL_MOD_DIR=extra \
      modules_install
    runHook postInstall
  '';

  meta = with lib; {
    description = "Casper Excalibur WMI driver";
    license = licenses.gpl2Plus;
    platforms = platforms.linux;
  };
}
