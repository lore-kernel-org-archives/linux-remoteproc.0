Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013881;
	b=PF9V+SJ7G4U0uagMJk9gn/nbyqhZc+F1vugmmG0+lemurjT86oeg4FQtWLK8r/BQeJ10
	 BXhCQyiZbEWiZxDq2dQIe3CsbRqtCQKXtwe2xVi+xKUxGuCY/Z2kK3NGpM3kRy8n7eQgc
	 67y3j3jvS7IFFEi9APHjGC90Us+4E5U/4dc/kHLAK7OMrdp8lcX+hti/Cq3ilECZS18No
	 6QIaiM7eCld57sdf7nfQS93yKwUUHAKBoUM5DTyNO3/nMKes7nAzBPWpwo/n++wl+fMrw
	 T9lpuPF25G8kfhKXRSzFQni9BdF7DiBDUOL13iO0gyC9QChfUog9N6xonmRDgm7XfTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013881;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3I+wn4oSJ178RliqfOeTBWpf1iQfgDZ20LaWrQCxrR8=;
	b=bWNsyqbTDJ8u2ixiVx3gA8Jhikr+eoj7zIhh51Ja2ip1It4dU0KzIJAQ+hwREBmaYOQJ
	 paGuU+z5rEEeP0bGH82H9trRHYtxqQhhIJf7KxvZo/YJTyiohibneZ5zjrJuhzCXnKKqt
	 0MvQUYumjuh8TpB5SlglfOewh8ooRQaZH9y3CQUBy7F2Q1UDzH1EnBfyxmUNHw2qQMd74
	 ms8Ys7jg1BXMI+gnBFdNjEKxUDgV70157kgK9fakuKDx81t3D9p6mVixRar5pvMcSM1aP
	 UzLU4l/w0ABhmPxQ0WBys6xDqJUhnYrczNecgcQ8mFFimzk8SS5EuPbBU/jPmBUVfcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9kjuoJC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80AB606A31A
	for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 08:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9kjuoJC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B37241F000DA;
	Wed, 23 Dec 2026 08:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013880;
	bh=3I+wn4oSJ178RliqfOeTBWpf1iQfgDZ20LaWrQCxrR8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A9kjuoJCzeb5BQIZcHo4a+zZXumE9sGcET0vAlPOnjK4u/dFfaT5kAVSjsqW0hYXT
	 0QNViH7hmFXYLDp60dRaom8mpMe07vASSCx2kpC5lPZuYPR6begrztZ2/LO8/90Ypw
	 MhjAROm/a8k45JfAupixq+Uv/WOkch1qh6UxWRe8ftm9TyZw0mgfmKogg8io01RTfN
	 7o0A3blkt62tcJBcc/K2bo2tWA5XZHa3mywWoI9JjBR1u1JmymKlNNRduBKbSeeuhC
	 BuM0rgVOikcPPFVkx0o8IqGezMdgwvUseyg3yjpJaZz1lRvYB84CJ++PxrFMYL06FM
	 o3AT5ksYmsWzQ==
Message-ID: <sashiko-outbox-285789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] remoteproc: core: Guard against a missing stop()
 in __rproc_attach()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghao Zhang" <hyz3367@gmail.com>
Cc: linux-remoteproc@vger.kernel.org
In-Reply-To: <20261223080319.1633948-2-hyz3367@gmail.com>
References: <20261223080319.1633948-1-hyz3367@gmail.com>
 <20261223080319.1633948-2-hyz3367@gmail.com>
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
Date: Wed, 23 Dec 2026 08:18:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] remoteproc: core: __rproc_attach() error path skips rsc table
  and state reset
- [Low] remoteproc: core: missing Fixes trailer for __rproc_attach()
  NULL deref fix
--

commit e92af1d66616cbd59dccc6584790b5ca3f0617db
Author: Yonghao Zhang <hyz3367@gmail.com>

> remoteproc: core: Guard against a missing stop() in __rproc_attach()
>
> When rproc_attach_device() succeeds but rproc_start_subdevices() fails,
> ->stop() is called directly to shut down the remoteproc. But an
> attach-only implementation (such as k3-r5 IPC-only mode) has no
> ->stop(), which causes a NULL pointer dereference.
>
> Check if ->stop() exists before calling it, and jump to
> unprepare_subdevices directly if it is NULL.
>
> Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>

[Severity: Low]
This fixes a NULL pointer dereference introduced when rproc_attach() was
added.  Should it include:

  Fixes: d848a4819d85 ("remoteproc: Introducing function rproc_attach()")

> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/re=
moteproc_core.c
> index 34214ad12c117..dc09a1ee79bc3 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c
> @@ -1374,7 +1374,9 @@ static int __rproc_attach(struct rproc *rproc)
>  	if (ret) {
>  		dev_err(dev, "failed to probe subdevices for %s: %d\n",
>  			rproc->name, ret);
> -		goto stop_rproc;
> +		if (rproc->ops->stop)
> +			goto stop_rproc;
> +		goto unprepare_subdevices;
>  	}
> =20
>  	rproc->state =3D RPROC_ATTACHED;

[Severity: Medium]
Does jumping straight to unprepare_subdevices leave the remote processor
running and its live resource table exposed to rproc_resource_cleanup()?

When rproc->ops->stop is NULL (such as ti_k3_r5_remoteproc in IPC-only
mode), skipping detach and rproc_reset_rsc_table_on_detach() returns to
rproc_attach() with rproc->table_ptr still pointing at the live resource
table.

rproc_resource_cleanup() then frees carveout and vring DMA buffers while
the remote processor is still running, and rproc_free_vring() overwrites
vring entries in that live table before rproc->clean_table is freed
without being restored.

On the stop_rproc path, calling ops->stop() without
rproc_reset_rsc_table_on_stop() leaves rproc->table_ptr pointing at
stopped device memory during rproc_free_vring().  It also leaves
rproc->state as RPROC_DETACHED, so a later rproc_boot() tries to attach.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223080319.1633=
948-1-hyz3367@gmail.com?part=3D1
