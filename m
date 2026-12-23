Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001760;
	b=cUvljHNwCjN0FGw+x9ivTtg3d6ILS2LOapfLH6qLLkYaCAheoVX85nkv1CjIhM+a0uUV
	 tMVhw1nRR3DoIYbWXsFF/jYdz9jopFMGORyOX8kQ8qPlRh/HN0U9XjxmEvAyj+G/PJ7Jr
	 esu5lZTzmTltkscJlO9iyOXy9uRwaKmbTL5ejvU5oCPB0rF8j+CM035RLOR3pg0ychFsN
	 SzU4tkf65geI00z6jdpj+7oYSPzdpf/pbE4jgIL3h/8ET8SSbSkpCjSAd87LIVUPYaHnc
	 Zc5ltzqoOoiznCLIIHtFRGc59gMg3d9ZZtxQ8K3N1/RRv3LkFFkozaAJu+6yrsWG6tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001760;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MyObQasSkNoOoGRtX0gGmRqvXiAnbWaTDZmN9T/oCCc=;
	b=iollEmmJvlnkR7DGsz8ew4lvraAz5zDi6MG+5ADgjq4WRVCtJAQbJAic6wiKhxgedCMS
	 oh6LhWEnCZJ12dVv+frhLgXPTs+nP3f3MS2HPPnHyI4PJLZYrMXiLFGIriUVW95rTr5Qi
	 yrcV39aZmFHmcQp68uaUrz36z46AfliuuxtcbasaQ8xctcBWy6CuWUXVrpOnGUfxwQTxj
	 RAyPt+NG/7voifSk0nkDsBpe8f+0JoeCx4+t3ge9mYGm2Yx6nSbuhdpZkLfTxUzQz6tgH
	 Y6VFS8HJqpp2v1yXc4gp1xbdHdcnK6EEaYIWPcWrl4wUeBfnDC0371lXsE0Jv46aB5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fR9X5yiX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6503606A31A
	for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 04:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fR9X5yiX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 561311F000DA;
	Wed, 23 Dec 2026 04:56:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001760;
	bh=MyObQasSkNoOoGRtX0gGmRqvXiAnbWaTDZmN9T/oCCc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fR9X5yiXT869kJpBD5lB3p8S7k99f+9LWMC5EXdUhDOHAkRpWPVLhMXMMELUI//t1
	 vPmYDSteFtfj8xOYm5kl+eIlp+515t7XxV5EiBc9BGXEkZ1NIXXlkn+8BWFC276E0R
	 Bn80AuHDf/GVMwufXpIRg5Uotkm1GsrOA675BaAr0GN0k7wxVXLl41CT6aCS6eLbNB
	 nJijEU9XV5f/FMTUXcrJpaA5kuMbg2E7weMv07DZN0NJkd/xMAddpg8zRTfD12PnLC
	 q7+u2uD7VNECvWrL22bjsJpYUmt5iYszXBSTNFONLc2CErAXXmNYAkIhN8dvUIyjTT
	 gNkwCI+C3qg0Q==
Message-ID: <sashiko-outbox-285544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 4/5] remoteproc: Fix vring placement within
 pre-registered carveouts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Koichiro Den" <den@valinux.co.jp>
Cc: linux-remoteproc@vger.kernel.org
In-Reply-To: <20261223044209.2741220-5-den@valinux.co.jp>
References: <20261223044209.2741220-1-den@valinux.co.jp>
 <20261223044209.2741220-5-den@valinux.co.jp>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 04:55:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] remoteproc: double-fetch of rsc->vring[i].da in
  rproc_alloc_vring()
--

commit 8a3bc41e38f1816470eb6cd8dd00125ce247bf15
Author: Koichiro Den <den@valinux.co.jp>

remoteproc: Fix vring placement within pre-registered carveouts

This commit caches the firmware-requested vring device address in
rvring->da during rproc_parse_vring() and applies the offset from the
carveout base when mapping the vring in rp_find_vq().

> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/re=
moteproc_core.c
> index 8ff4cb50bf2bd..75c6dc7ab22fe 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c
> @@ -397,6 +397,7 @@ rproc_parse_vring(struct rproc_vdev *rvdev, struct fw=
_rsc_vdev *rsc, int i)
>  		return -EINVAL;
>  	}
> =20
> +	rvring->da =3D vring->da;
>  	rvring->num =3D vring->num;
>  	rvring->align =3D vring->align;
>  	rvring->rvdev =3D rvdev;
> diff --git a/drivers/remoteproc/remoteproc_virtio.c b/drivers/remoteproc/=
remoteproc_virtio.c
> index ebca12bdb1fbb..46f3e038e4634 100644
> --- a/drivers/remoteproc/remoteproc_virtio.c
> +++ b/drivers/remoteproc/remoteproc_virtio.c
> @@ -153,8 +153,8 @@ static struct virtqueue *rp_find_vq(struct virtio_dev=
ice *vdev,
>  		return ERR_PTR(-ENOMEM);
> =20
>  	rvring =3D &rvdev->vring[id];
> -	da =3D mem->da;
> -	addr =3D mem->va;
> +	da =3D rvring->da =3D=3D FW_RSC_ADDR_ANY ? mem->da : rvring->da;
> +	addr =3D mem->va + (da - mem->da);
>  	num =3D rvring->num;
> =20
>  	/*

[Severity: High]
Can a double-fetch of rsc->vring[i].da cause an out-of-bounds write in
rp_find_vq() when attaching to a running remote processor?

rproc_parse_vring() caches vring->da in rvring->da, but rproc_alloc_vring()
still reads rsc->vring[i].da directly from rproc->table_ptr for
rproc_check_carveout_da() and rproc_mem_entry_init().

During rproc_attach(), rproc_set_rsc_table() points rproc->table_ptr at the
live shared-memory resource table, so a running coprocessor can mutate
rsc->vring[i].da between the two loops in rproc_virtio_probe():

Host                                Remoteproc
rproc_parse_vring()
  rvring->da =3D vring->da
                                    rsc->vring[i].da =3D mem->da
rproc_alloc_vring()
  rproc_check_carveout_da(...,
      rsc->vring[i].da, size)
rp_find_vq()
  addr =3D mem->va + (da - mem->da)
  memset(addr, 0, size)  <-- out-of-bounds write

Because rp_find_vq() does not check that da falls within the carveout, an
unvalidated rvring->da (including unsigned 32-bit underflow when
da < mem->da) makes memset() and vring_new_virtqueue() write to arbitrary
kernel memory up to nearly 4 GiB past mem->va.

Reading vring->da once with READ_ONCE() into rvring->da, passing rvring->da
in rproc_alloc_vring(), and verifying da against mem->da and mem->len in
rp_find_vq() would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223044209.2741=
220-1-den@valinux.co.jp?part=3D4
