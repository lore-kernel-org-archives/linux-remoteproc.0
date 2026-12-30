Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644430;
	b=my6187S1TXY7NUr8VP6YkMWZwZcKfH1SYKxb32Fhqk2RbEjEnFcc9auY1FGsM3QwnPoE
	 iPY/iY4i1o7HYv2nqyP+AxBTnIe83O/fcQjaC4M8C+lMZYc5ug6q1wL1V2v/MBdLAC5PQ
	 K2DsNqHb9UNvZb0VqpbtF5B7oqaZaPe5nArFX/Ht/WLNRLoa7LuDJb74uw716cwtf1ZKy
	 nt1QTUqNbjERXsOiHAWuOXHA+lJpbq1SKm8u+lx7pt2+fmlgUqh5g3dBs80mlHdt1VXGY
	 dkKPZhATMskRrXs/qKxn5l7zeDTn8paJZ1k3RzOwuTiA5mP2GHK9kzhmYA4jNlYAOKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644430;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gK5RzvJNIkoVOWyhKnXXgzESKBz8k8P32jt/z39LI28=;
	b=ZFJC0YtUmwS+8ok3taXwORl9x/B5lRz/SlCGV35INGfYuWXCue7Jzr4yWIqnqeXbu3gs
	 bfN7r2urguXlpPCaUHfnlng+DOdh3/rndbprugSi4bMfvDnaFd16lJUY9UzSCePStocyi
	 fnTZw5WXN05XCuQDr0qiIS2l5wQ6kNjlqqp7xIzJaTNBguQikJuxrYaoypWyFHm2+IOUR
	 7sjFJyCvZekgI79ii0NK9ysGLTRkvL+9uCFnv/vZv9rySJqKERqCK29yXJg719UzBicNY
	 qmq4CA7VuAGazW+IuT3tdY/TSMSDcagFFU06yG2tWTqT3eeb8/XN8ZuxqTdqRcgRcnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxPVM1je;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5E1606A31F;
	Wed, 30 Dec 2026 15:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxPVM1je
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A3DF1F000D9;
	Wed, 30 Dec 2026 15:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644430;
	bh=gK5RzvJNIkoVOWyhKnXXgzESKBz8k8P32jt/z39LI28=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JxPVM1jekww/fdgCS9aAhHUC3rvkrIi/bz6uw0QRfvetm4JjEpScWIBWC7xDke4m5
	 BJlkuotKQa0Nl3gFks7Ba8/omiW0chZZoSSYDS+j94ABh8FyxFviZXfIcH1zgqy3NG
	 rtG3k+R9r6p3/nEBy9Qmp3MzAtmnR1kqtSRNBcZTFfUd9SgxyLL3h8cHCpNsgllMZP
	 lior9ROvbSRI9jzWg/SUgDy8CGAqNaEHUirE+z2i4AI67Wme3JRaB239xqbRRGuvSX
	 v8P1QexaVd4hABo7DeKwwhRMd66AwQtI6z0b1cW4Ne6bRtY69peGnv3PM9pwI+u+mO
	 pf8R4+Wd31CYQ==
Message-ID: <sashiko-outbox-292986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] mailbox: imx: pass u32 messages by value on generic
 MU channels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Francesco Valla" <francesco@valla.it>
Cc: imx@lists.linux.dev, linux-remoteproc@vger.kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261230-imx-mailbox-byvalue-v1-1-91fa9742d547@valla.it>
References: <20261230-imx-mailbox-byvalue-v1-0-91fa9742d547@valla.it>
 <20261230-imx-mailbox-byvalue-v1-1-91fa9742d547@valla.it>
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
Date: Wed, 30 Dec 2026 15:27:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] firmware: imx-scu: unconverted generic MU path crashes RX and
  corrupts TX
--

commit e684462616ac6d990bd74d8dae9dff2bc68d118f
Author: Francesco Valla <francesco@valla.it>

mailbox: imx: pass u32 messages by value on generic MU channels

This commit adds helpers to encode and decode 32-bit payloads directly in
the mailbox void * argument and converts imx_mu_generic_tx(),
imx_mu_generic_rx(), and their callers from passing pointers to passing
values.

> diff --git a/drivers/mailbox/imx-mailbox.c b/drivers/mailbox/imx-mailbox.c
> index 683ccea6f2ba6..6f612adc0c62e 100644
> --- a/drivers/mailbox/imx-mailbox.c
> +++ b/drivers/mailbox/imx-mailbox.c

[ ... ]

> @@ -249,14 +250,13 @@ static int imx_mu_generic_tx(struct imx_mu_priv *pr=
iv,
>  			     struct imx_mu_con_priv *cp,
>  			     void *data)
>  {
> -	u32 *arg =3D data;
>  	u32 val;
>  	int ret, count;
> =20
>  	ret =3D 0;
>  	switch (cp->type) {
>  	case IMX_MU_TYPE_TX:
> -		imx_mu_write(priv, *arg, priv->dcfg->xTR + cp->idx * 4);
> +		imx_mu_write(priv, imx_mu_from_message(data), priv->dcfg->xTR + cp->id=
x * 4);
>  		imx_mu_xcr_rmw(priv, IMX_MU_TCR, IMX_MU_xCR_TIEn(priv->dcfg->type, cp-=
>idx), 0);
>  		break;
>  	case IMX_MU_TYPE_TXDB:
> @@ -295,7 +295,7 @@ static int imx_mu_generic_rx(struct imx_mu_priv *priv,
>  	u32 dat;
> =20
>  	dat =3D imx_mu_read(priv, priv->dcfg->xRR + (cp->idx) * 4);
> -	mbox_chan_received_data(cp->chan, (void *)&dat);
> +	mbox_chan_received_data(cp->chan, imx_mu_to_message(dat));
> =20
>  	return 0;
>  }

[Severity: High]
Does this break the !sc_ipc->fast_ipc path in drivers/firmware/imx/imx-scu.=
c?

When a legacy DT binds fsl,imx-scu to a generic MU without the
fsl,imx8-mu-scu compatible, imx_scu_probe() leaves sc_ipc->fast_ipc false
and uses imx_mu_generic_tx() and imx_mu_generic_rx().

On TX, imx_scu_ipc_write() still passes &data[i] to mbox_send_message(), so
imx_mu_generic_tx() writes the truncated lower 32 bits of the kernel address
instead of the RPC word.  On RX, imx_scu_rx_callback() still dereferences
msg as a u32 * and struct imx_sc_rpc_msg *, which causes an invalid pointer
dereference oops on every received word.

When !sc_ipc->fast_ipc, imx-scu.c needs to encode with imx_mu_to_message() =
on
TX and decode with imx_mu_from_message() on RX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-imx-mailbo=
x-byvalue-v1-0-91fa9742d547@valla.it?part=3D1
