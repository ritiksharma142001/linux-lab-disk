# Linux Lab disk

The Debian disk image behind the [Linux Lab](https://eritik.vercel.app/tools/linux-lab): a real Linux that runs in the browser with [CheerpX](https://cheerpx.io) (Leaning Technologies, Community License).

`image/packages.txt` lists the installed programs and `image/setup.sh` sets up the user; the **Build the Linux Lab disk** workflow turns it into an ext2 image, splits it into 128 KB chunks and publishes them on GitHub Pages, with `latest.json` naming the current image. Change the Dockerfile and push to rebuild.

The build is adapted from [leaningtech/webvm](https://github.com/leaningtech/webvm)'s deploy workflow (Apache-2.0).
