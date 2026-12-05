{ lib
, rustPlatform
, fetchFromGitHub
}:

rustPlatform.buildRustPackage rec {
	pname = "verso-reader";
	version = "0.1.0";

	src = fetchFromGitHub {
  		owner = "romankhadka";
	  	repo = "verso";
  		rev = "v${version}";
  		hash = "sha256-mMBafe+QQg26WIYfMeft58usKYqHAXWhWtmxAjpj5Aw=";
	};

  	cargoHash = lib.fakeHash;

  	# Skip tests during build if any require network/filesystem fixtures
  	doCheck = false;

	meta = with lib; {
	description = "Terminal EPUB reader with vim navigation and Markdown highlight export";
	homepage = "https://github.com/romankhadka/verso";
	license = licenses.asl20;
	mainProgram = "verso";
	};
}
