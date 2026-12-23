Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013783;
	b=niXC+B2FXXPYTsiMT6mDGOM+QX63OfcLWxAARgabGnLzx1srX6fa3d2wkkz5X5GtYhFe
	 s8Uktn0wdymoOJVFap21uYIgPezr1PU9koe0nGRSD469Zvb3vaz35Z6rIVbGIlr5nkp0R
	 sVzPH5pxVdomoTEgC3XnwpFtm67Tog5d/NJffDlTsaAj2HDgvns6/oXPfRpPMTpjjtcHZ
	 lgTVr+NGI8gOKYzJ7K2YMZHrEp6zNOjsqrfZljdKhhaEWot4Yju9eK6iFfvzPmA1pGCDA
	 cAUPzgsXLsgDd5MRZBF1hxkUHkGaqfX3ZmfMAOCLfS3oSvq2zg1OAIiAoTlwhyZxS0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013783;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Anfn0FDFCb+r8hIVSDjJeiYZRVjyPiyPoFDZkneoKas=;
	b=5hbBFyz6T54IiMIxy/YYI+IxXWTTdrMawGjwvaIMfOudqXY8QZBB/S77Lhrdm2ZvFAF8
	 GyIdcG8TI38CFE1CZNuwx84eSr+/sKpa2tIbk3lKpe2UmopVgMH1Vib2COKd8pTmsTF+T
	 3IUuS+9OtCYeD8fUuXyEzN9uaT1xT8sQjGp8eT1ljBoV/Hum4AON6tg59lNuJaY4fyr76
	 A8RvPZ825mm9hqxBZT6I+OAZOfgKwBQN2/LrjMyxLzNj8gkFTN5TuEZdLfpkeQzOCB/Py
	 fR3dUVtix5Qbpfq39SHOp6q2GKIV9zVtscb+Bq69cT2TBzJCMOIrKlNA5P4q3woWyTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gU1kpdd2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B045606A31A
	for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 08:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gU1kpdd2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE981F000D9;
	Wed, 23 Dec 2026 08:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013783;
	bh=Anfn0FDFCb+r8hIVSDjJeiYZRVjyPiyPoFDZkneoKas=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gU1kpdd2ApY+EsM8ZyL0a2iw1a0DUB6B5bdBxwXssYr0fejTb13utxNb+Xd9Q9qjL
	 /gNrQZvHcvGM97NIqZeVT8svzQqBM5Kvf1csLqjAHVsj865018gRMwAGAhb93ChKnI
	 y5j8s+f9M/tXGtklTC5c5UWchY3sRh569w4tuvvJEUi21bf+XBbxTNAy3j0Z1jt5fA
	 hweYWZ9ciczHDg6IB5p2HZyS12KcJY9797sKZLio68lJ7oEp6/6jv8P+8gDLlwmgeZ
	 6bLDBl+wNOQD6+Wktjw0pBpzYG7qb39Ufxi9H5LCMsrOp5pXMn91XivuJ8lO8Vbxa9
	 CdIDVYDMGmVlQ==
Message-ID: <sashiko-outbox-285781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] remoteproc: core: Clean up after a failed
 recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghao Zhang" <hyz3367@gmail.com>
Cc: linux-remoteproc@vger.kernel.org
In-Reply-To: <20261223080319.1633948-3-hyz3367@gmail.com>
References: <20261223080319.1633948-1-hyz3367@gmail.com>
 <20261223080319.1633948-3-hyz3367@gmail.com>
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
Date: Wed, 23 Dec 2026 08:16:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] remoteproc: resetting rproc->power to 0 on recovery failure
  breaks refcounts
- [Medium] remoteproc: ret < 0 check in rproc_boot_recovery() drops
  positive errors
--

commit 1c7b472322b87d2673746660102027253eb0a891
Author: Yonghao Zhang <hyz3367@gmail.com>

remoteproc: core: Clean up after a failed recovery

This commit cleans up acquired resources on failure in
rproc_boot_recovery(), logs recovery failures in rproc_trigger_recovery(),
and resets rproc->power to 0 when a failed recovery leaves the remote
processor offline or detached.

> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/re=
moteproc_core.c
> index dc09a1ee79bc3..1abe640ea3a24 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c

[ ... ]

> @@ -1824,6 +1824,23 @@ static int rproc_boot_recovery(struct rproc *rproc)
> =20
>  	release_firmware(firmware_p);
> =20
> +	if (ret < 0)
> +		goto clean_up_resources;
> +
> +	return 0;

[Severity: Medium]
Should this check if (ret) instead of if (ret < 0)?

rproc_start() treats any non-zero return from rproc->ops->start() as a
failure and returns it verbatim.  Drivers such as imx_rproc_arm_smc_start()
return raw ARM SMCCC status codes (res.a0), which can be positive on
failure.

When rproc_start() returns a positive error, this falls through to return
0, skipping clean_up_resources (leaking resources) and leaving the remote
processor stuck in RPROC_OFFLINE with rproc->power > 0.  Checking if (ret)
also matches rproc_fw_boot() and rproc_trigger_recovery().

[ ... ]

> @@ -1864,6 +1881,21 @@ int rproc_trigger_recovery(struct rproc *rproc)
>  	else
>  		ret =3D rproc_boot_recovery(rproc);
> =20
> +	if (ret) {
> +		dev_err(dev, "failed to recover %s: %d\n", rproc->name, ret);
> +
> +		/*
> +		 * If the remote processor is offline or detached, neither
> +		 * rproc_shutdown() nor rproc_detach() can release its power
> +		 * count, so reset it to 0 to allow booting it again.  If it
> +		 * is still crashed, keep the count so users can stop or
> +		 * recover it.
> +		 */
> +		if (rproc->state =3D=3D RPROC_OFFLINE ||
> +		    rproc->state =3D=3D RPROC_DETACHED)
> +			atomic_set(&rproc->power, 0);
> +	}

[Severity: Medium]
Can unconditionally resetting rproc->power to 0 here cause a stale holder
to shut down a newly booted remote processor?

rproc->power is a shared reference count across all rproc_boot() callers.
Zeroing it on failed recovery silently discards existing references without
invalidating prior holders, such as a kernel consumer or an open
/dev/remoteprocN fd with cdev_put_on_release set.

If another user then calls rproc_boot(), rproc->power becomes 1 and
rproc->state becomes RPROC_RUNNING.  When a pre-crash holder later calls
rproc_shutdown() (for example in rproc_cdev_release()), it drops the new
user's refcount to 0 and powers off the active remote processor.

The same happens for RPROC_DETACHED and rproc_detach().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223080319.1633=
948-1-hyz3367@gmail.com?part=3D2
