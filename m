Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001652;
	b=N/XfKKVCcJxB2TJgtqryiDEqo7rZzbEp5eL/YWM0ld3B/cxbrm6mkOTeLi7+p1MTEqFO
	 37sBkvEredaDji7MAAo3piwKxz+WjOJQWuIfLV/lVZnVWllIHZEhWneiq50FEGl8uMkQ+
	 q5+C+O5mihpBqF2pCW5zyffH1Dzd14dP9u6ObCIKWj8VcLVGK/pafTb92XwyJuuWzf3vx
	 nj6aHJ0TC7GV3KiUtiZoe5fej+k0vA+Ggnx3Pkxhhj2WnZVHvOdSyesi07Isy4Y0HqKgc
	 YPzxwOQrJ946iokuQSGWZ5wizgsW/7Xvkpx+6RG5euc760lg9lSs1rxHkOtrBbETgRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001652;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zLJC/Rfc4NWaSd9uug/sNhyjS14Kzex/6E1QCpNUqQQ=;
	b=DFeDLPrHlCTQY/e848d8uuLN4HHCtWO4LCmNPrfLvQyY8GNxMFJcUeEJv48RDVZvp/5g
	 lFHh9rLmT1oL8+/KpY07nI9FzyDY7GO3szHcDy0JbB9Xb8xJjM5HlSFBXivefHnssHJPu
	 UD79UbKl8qjOCEqfLyT4KqqmpO9WNmaPm7JhEF5vRPt9Ahlbze6eQatTNEmBxuZIZeqpn
	 lDRvrI+8eIwl1OnAWq2SO1mbLCCPwCg2BWlm94ZVe9n3bF1UzFoBBx9wt3bTavGC18Ea/
	 JXPLaNkn+g87K7P9xZGopRXB4OvbptF0KF8zsH3TemYLT2tTOmrJzSLLssuWsrXS19w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgRa0qII;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFAD606A338
	for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 04:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgRa0qII
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877971F000D9;
	Wed, 23 Dec 2026 04:54:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001652;
	bh=zLJC/Rfc4NWaSd9uug/sNhyjS14Kzex/6E1QCpNUqQQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DgRa0qIImH965OxIy31DA7ev4BZPwZtedejJhNKkTXAvmrEmgSGr/Og0J98O+Ygw2
	 ZnlPv0L8H6F7bC2prMdSKR3giKMX/PlXGQR7OHMx0YHYf7GshTg+408PtB1bsOChda
	 gTDZlTp+Lsx5MMlyO5ija4xghn5lPBTJhRSdjepA/gT3gRz/GNDM6N2kB6Ux7SV8Wg
	 Nu4wtvZH5WbUAQ4UUHRyPJ0+hfLiGAEeEY+lGdAB6VbOocBeFfgQZW0AY7aXdvsR/p
	 jQPCudtrjPE9ILy9UySwiT15nwJhSauqO8mNMjL7lQTSf6y+nlucKKp3GZDtxP/2nL
	 T2nW/05kuu/AQ==
Message-ID: <sashiko-outbox-285542@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 5/5] remoteproc: core: Allow pre-registered vring
 carveouts smaller than a page
Reply-To: sashiko-reviews@lists.linux.dev
To: "Koichiro Den" <den@valinux.co.jp>
Cc: linux-remoteproc@vger.kernel.org
In-Reply-To: <20261223044209.2741220-6-den@valinux.co.jp>
References: <20261223044209.2741220-1-den@valinux.co.jp>
 <20261223044209.2741220-6-den@valinux.co.jp>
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
Date: Wed, 23 Dec 2026 04:54:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] remoteproc: TOCTOU re-read of rsc->vring[i].da in
  rproc_alloc_vring()
--

commit 4c561128af0d357598df4f03e532f362db5d3e13
Author: Koichiro Den <den@valinux.co.jp>

remoteproc: core: Allow pre-registered vring carveouts smaller than a page

This commit changes rproc_alloc_vring() to check pre-registered vring
carveouts against the unrounded vring_size() and only page-align the size
when allocating a new carveout.

> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/re=
moteproc_core.c
> index 75c6dc7ab22fe..bdd22da0e96a7 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c

[ ... ]

> @@ -342,7 +342,7 @@ int rproc_alloc_vring(struct rproc_vdev *rvdev, int i)
>  	} else {
>  		/* Register carveout in list */
>  		mem =3D rproc_mem_entry_init(dev, NULL, 0,
> -					   size, rsc->vring[i].da,
> +					   PAGE_ALIGN(size), rsc->vring[i].da,
>  					   rproc_alloc_carveout,
>  					   rproc_release_carveout,
>  					   "vdev%dvring%d",

[Severity: Medium]
Can re-reading rsc->vring[i].da here instead of using rvring->da cause an
out-of-bounds write in rp_find_vq()?

During rproc_attach(), rproc->table_ptr maps live shared memory writable by
the remote processor (for example in stm32_rproc_get_loaded_rsc_table()).

rproc_parse_vring() caches vring->da in rvring->da, but rproc_alloc_vring()
re-reads rsc->vring[i].da for rproc_check_carveout_da() and
rproc_mem_entry_init().

Host                              Remote processor
rproc_virtio_probe()
  rproc_parse_vring()
    rvring->da =3D vring->da        (out-of-bounds aligned address)
                                  rsc->vring[i].da =3D valid_da
  rproc_alloc_vring()
    rproc_check_carveout_da(...,
      rsc->vring[i].da, size)     (passes validation)
rp_find_vq()
  addr =3D mem->va + (da - mem->da)
  memset(addr, 0, size)           <-- out-of-bounds write

Since commit "remoteproc: Fix vring placement within pre-registered
carveouts", rp_find_vq() computes addr from rvring->da without re-checking
carveout bounds.  If rsc->vring[i].da changes between the two reads,
memset() writes at an unchecked 32-bit offset from mem->va.

Using rvring->da instead of rsc->vring[i].da in rproc_alloc_vring() would
keep carveout validation and registration consistent with rp_find_vq().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223044209.2741=
220-1-den@valinux.co.jp?part=3D5
