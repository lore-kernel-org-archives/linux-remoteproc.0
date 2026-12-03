Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314405;
	b=VkdiXNqfQGAdABpW/4DdC2uo3RG/BqvHPQ+0geNT9rMnytymlop3ocTm9SIg1X/db4jj
	 zvSev5A83l/9b1Odto4OuER3ZCakIlwDUi54/5oCsQeeJEUs9QzKEVQ82w/G1tqjH6MXK
	 GAnmdUHGCeVJIxr+LI3A9/Lah1U9BvXLMEQDnS2CBOZ/EgOmw+YahBO2ceJBfcK8cSxiO
	 yCPrjfWBdYZo1UfpS1nN9oLz06fNdjuwKjKgBzdlZu04lNR/Fj9pp5sQaVFRpTrSVyFf3
	 7t6XA4tG/n93JLUCP/Ee+vflOrtKLfHHpMiPNK9PternjSD+B6ktZRD2mKRHvOtlWpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314405;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=KB4ce++DABWsobk9KPHOeqRkNiK5nHLF1K+f+0JmNE0=;
	b=abs0mY6VnrOWkIpajOpbSj8RJymLbfVOpS7bE+wLEvSKq9Y1BBSfZQXJtVjcCj/sjrzw
	 Qj61WAE+VzxCv2Yi1I6/Zoks67TrQGUAINApP2isJNwXBFQg9EAeCXav7c00+TGq6Isiu
	 wFX6FRJn1p8n5eGXaecsMJhJMmT93IuX3muy98tv4ULzuo/AGJegALpSj1vlvHLJpY54L
	 TY0hnJYyqOx/bwkxw4Snue5e2E60GKJyrEI06Fs4ihDjT498+zgjDDQeMTqBCRZ/JjgQd
	 iv6k35NWZET3uN5tIhnOgqzOlFBEgFQy4LISbpHoseZVgX93Bj3QfSW/W09LzOAsJYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Kd5V4ZBz;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D162F606A32C
	for <linux-remoteproc@vger.kernel.org>; Thu,  3 Dec 2026 16:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D162F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Kd5V4ZBz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=KB4c
	e++DABWsobk9KPHOeqRkNiK5nHLF1K+f+0JmNE0=; b=Kd5V4ZBz3/V5A75o+/Ud
	QjCRjb8mCDB0HwsDEm1cV8gM22zfcMwxGtH6BPmQrKC5Qu9zu5juNVwNQyE7mLGb
	H4mpdNGS6lLrQCfCIHGORqEJmkja0x6xXn0fZ9LEJfd6im/N1pL9sbN6JU6o51ak
	gJvZV3u4WjEcVFJ+AFo/8fGIizJ8kA8w7Sj+btan6Zh1hjBIItJ3DfG9VA7FYgyl
	hbHPBMwnjfcpgmTK+yQuS2fCKxy3L/LMngW3FVNotCtesOYJG3R9T5idNkDZFWEJ
	AgZ6fYm1XWhfoN0vugAUhoRXkJFcBYn1Xe9/Rt+71e9zWaH7EZb7prJG7KuagdWm
	Mw==
Received: (qmail 360324 invoked from network); 3 Dec 2026 17:13:19 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 3 Dec 2026 17:13:19 +0100
X-UD-Smtp-Session: l3s3148p1@vWetCb1hdoEujnuT
Date: Thu, 3 Dec 2026 17:13:19 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Mathieu Poirier <mathieu.poirier@linaro.org>,
	Marek Vasut <marek.vasut@mailbox.org>
Cc: =?utf-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>,
	linux-renesas-soc@vger.kernel.org, geert+renesas@glider.be,
	linux-remoteproc@vger.kernel.org
Subject: Re: R-Car V4H remoteproc and RPMsg support
Message-ID: <axGVGtUN8744vafx@ninjato>
References: <CAFQZb6JXZPg3Ku2y5bKPFfJRD+qdR7Th5sUa01+t6FB41mYRuA@mail.gmail.com>
 <CANLsYky79gbFQ0Ogf6fN_7zZjN6grgvTWXprBW_y4N8LLgofSQ@mail.gmail.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="4CWjVl9hL/esx0AW"
Content-Disposition: inline
In-Reply-To: <CANLsYky79gbFQ0Ogf6fN_7zZjN6grgvTWXprBW_y4N8LLgofSQ@mail.gmail.com>

--4CWjVl9hL/esx0AW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable


> > I've recently been working on IPC between Linux and Zephyr on the
> > R-Car V4H Sparrow Hawk board.
> >
> > So far, I have managed to get RPMsg communication working between the
> > Cortex-A76 and Cortex-R52 (RT0) using MFIS, shared memory and OpenAMP.
> > I've also run some stress tests, including virtqueue rollover and
> > backpressure handling, with good results.
> >
> > Currently, I use U-Boot to start the R52 firmware and Linux to attach t=
o it.
> >
> > While looking through the mainline Linux source, I noticed that
> > rcar_rproc.c currently only supports Gen3, while the MFIS driver
> > already supports V4H.
> >
> > I'm interested in extending the existing remoteproc driver to support
> > V4H, starting with attach-mode support and reusing the MFIS mailbox
> > driver.
> >
> > Before going further, I'd like to check if anyone is already working
> > on this or has plans to support it. Also, do you think extending the
> > existing rcar_rproc.c would be a reasonable approach?
> >
>=20
> Extending is always better than re-inventing.  We can revisit that
> approach in time if need be.

I asked Marek the same question at ELCE in Prague and IIRC his answer
was that enabling cores on V4H needs to go via firmware from Linux.

Marek, do I remember this correctly?


--4CWjVl9hL/esx0AW
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsRlRsACgkQFA3kzBSg
KbZTXw/+JE0Fr7wapXN7BQ5BUV8tt+zLXfLnwfT1rNpbI1VSXc+C9d1RIX+p/dfx
67tChcYOJYAUB8Cf9wg3MEDDYWceB2hqG0wLjupARqwjPl5FZqTzA3t2X7bHkoA1
OAbBwUWHuUBGUCFlbghtLOiQF+ZvkcRTjmk+kjj1M9tXe8So50O0j3ZoG+eJlkFZ
m9/glrxYRxNUohQpzyqAmBq42Kn/r///MJWwOW5PpSr9bOQy2u8TOQjotS7DbZX9
jCecNrsphqkosauCpuTwD/6QoQwSfHwvhqBa7IQZclLoUJSv9GI1WiXQjFrHjpqm
hagw4STETW8sdH1uvCdYr4+3rpYDkZj40gHWEkf8i5JMjOpg6ZaOQgeRv80Bk0M/
9dvqOiO+3pR9FowcoCzwW7W5D4y9tUDPNVzjcwoMxFSGmIuVc6UFeADPqBwa+0sG
4C8ldHmRcGUe6KzzFVShG0XVGtvi07ZQSNYe/2pSQqUMitkp2DM6e9driDsxF8Br
L/Ht8oo2plW0A5YmHCDfvt9b0PbPiY7FFPsntiUxQAjrSF5qMnBJX/1tVY5KmrAL
41t2hh1dsmD7IYsODRqhLbwMxKRoTw18WXDqaprgglC/3SPTAVWiWj/ZvFEHJmH7
O/X2PleRAbcjGJeUjb8jTUlB9/p3ZZfUjNEfW4u0n5G/llrMywI=
=syQu
-----END PGP SIGNATURE-----

--4CWjVl9hL/esx0AW--
