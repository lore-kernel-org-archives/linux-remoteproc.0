Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795942164;
	b=oDPJS3pKbWFjktViNeR/5SrrUNK45VOmrtwntIAmuHAeRVEDLuSopb/ppW+0XZjs7gGQ
	 vCfG5Vrgk8q1HHQAI6F1dXyfLrRCFFNiwByR4hY0K41RE+88XMnRFUc3J6v2ZLW69ybtz
	 MQWoANMg12n14ED2vC7fMf1JUjWLEYRtKmPJOFaSOuxlcty6dg5QgEaWyznFCd9k8pm6S
	 TdjBRWgIQEQeQcMBSVYYBFHXWrcarZ2hQRmKZWd+cpctbaJ2MTyH7Px58oTO3FGONo+/1
	 MR3qeN8rvdQ9PPGNW+HwB52uNdNS3+0xLwOUMfD+arP3DPgRz6jIkVTT7l9222Hk7Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
	b=ifQ9L0lVKymZEJRlzhmOfwqSSJ6gg8+buhN0J9VJwtVstdYGTPcUKVZcyfErraqcMWWW
	 B7mGKkq7KK8rCDbyEmFlaor7LYrlSIFESm/tX8TysvCcrp782bmTYUHz/qc0X4V+dSe8a
	 xyCx9daFHb2+vWp6z7DuE+Pw9eYGur+WFgyc6aZb1hrGQ0jpgcCcoZPY98fX9CbfuRkHA
	 xf9X+7eucThZS5KMRgq2dkRo1peXGvWfmF2aX8nxtcffFCXnt5b8hAhyjShx4Y0vUW5zw
	 GeGK9GvEG+pEgSLYrWWNPFeTz9lAGNIzMEnde6FE97v0A8MoPL4jMdqRd3YdrYC2jjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Lyd/Cpwh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D905D606A325
	for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 08:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D905D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Lyd/Cpwh
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-9496473b511so1127213085a.0
        for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 00:49:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795942162; cv=none;
        d=google.com; s=arc-20260327;
        b=rSbdF8Df1WAZx6+MNl/hKpPadZ8v4f57BWAdEfLtxo78b4LK8xFIS83mA3pados/oo
         cZ4z0paYt08sFBni4Ej7OJkNnJ9X2QxBnhdxjebQYZDvqq+McxCacFh6yvdRIcrkieM4
         O+CiKRBr0ytqkKaPca2CO0VcPTYTHHHyrdtpyLOOdhZ32cWUdJ+3474QZmYAm0toyZMI
         8Vx7RFVW5VtaRQXVt5jOdbxwvne0kSCWwTYLbjbXWCcbwphR7wX6EY3PcXq/YBcVVlCP
         rSOGBRtG61Cd8XfLaHfGhpWPoBOtT2ZlYyCsUmT32/uR7Ew0U+wa3MpddblQXqTEiG5s
         NfTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        fh=LHG5rfxN8DPx6BtVd/v2ef+YmgcsfqJPI7ebvK6w+is=;
        b=quG4/uOpM+VtGCNIFg97ZxU6BkrIhKnJyt/OHl+/WRKGE8bpjrxdPLo6dYd7RRlKLV
         gTbeij/9mfUxEvCsdzGpBxEBeCPJnYhGRywQbYXGpE1MiiUzl+NClePKkVn8AUGP9GSY
         9kygKjoMWHzh94NubRV4PrmkqzM0olmsxmbHzNIlfLBCiaYPQsrk2YWTSB2AjWlDCVo6
         onBtmISjuTYecTTPwQJm2ft22MHkNrATrJ9+YGLPNZZ0lrcODyG2YSQB70LoajjEgXs5
         Z9drEpVrRTtjrAY0jSekVBRE0SZVl7LgXOE1t9e8mXMeAx+b1ScIy5ijjuFBRE9UNkau
         Tp+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795942162; x=1796546962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        b=Lyd/CpwhziaZqroXW4mHNbNKcri2pR3UEOLTUdH/hTeWW9m90ATVAiYVX+K2s7ziTb
         Dik+Y/M4yWBhHXZquvGyN9S8iuukn6SR8au+PSspd09Neqvys4Y5ixgpDSIrfGibwFpv
         xWCTToPGKjFJBVq1fg9A4O37Bz338U1txqqBjaXT/auzra2VcbeEV5EH3dYlAENCQRpu
         O2d3l9gwj864TOZUiJTnD6rUdTLjQbfr/mkOqrxpPJgKWgKELiwCr04pic9r+b19HXbT
         vP/DKwcRm1q+4a/bjIUhOMy9ZD+lCllu+pXRGrEAzMS94EJsIWwWsT7OWKS/6s570FTy
         wKug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942162; x=1796546962;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        b=lz9d+GXv80CfgqlzccsBgj9IwiwjU51RzP5+yu8U7227+cu/NWbJ78o3II5OypjOHh
         eVHeYAVq3ppcACY94J/EHamzuL7Wne1VE65EJQ3MsCERc/aB8irTvVFGs4TzfxgVlpDt
         0tVfxV4RZfdxo/TuglrEb1og3PvvQS7BCdkBxL4ZWNXRq02sJ7DIGFFtw0lYqov4UfAX
         UtP6RDrXAFfAtH8BO23HhANWMt8REWKeyRF3Ecxj8GLfbaFqQ/JbGncn4YqF7iREHRRA
         ybqhpAXYYbt22o+gf1GWBDb2NFnD9w/I4Zt/Vld9ZGTZ3Kpw7vDG6AWi1OyjWvSypuLy
         WwbQ==
X-Forwarded-Encrypted: i=1; AL+hErGxd82CQ3+KtacDDRnXXZI3SgOSrPrQ/d5ntVzSqdTvAIWxWIXSV3oe3wSiTwoFhwe+fh7EBo+wNWJJBtXCVInu@vger.kernel.org
X-Gm-Message-State: APuU4Z/UMQa+rm14jkCpbmPa9xRRsuYk4J4VXcRSag82THivciIYC+4Z
	CEA19jk8Dq0wCYJ6iSsYHZe5c7W97KnylKijGmeeytb3HFTnDDfchNeHI3SITnxwndEXVwoWcNI
	FtD3IJsCWMIqyW0gy3vR2XxNgcukWD23Pyero0TvYGw==
X-Gm-Gg: AZFdTZe0iYva0w9jVHtRzDnecKNxwPgZ0fSpghNJFz6xuI/XJiCmSOvDr1J5M9eLbjj
	CCHfryhu1w8JLYqjld6g0PjaWOUZxq0bXPkIodpJf5QGQim6QSkWOIWCpQr3s04cevWq+4XdJCa
	tGAhRZLTdNzqK3/1GlsIyqDiNsfip4V+Pc49V55dhz5XddLNu7fSWBmc8C/b8cB6xRoNOvi7TnD
	sAzjqYNSPjN840YtcRIiFyv/fR8nXcktBTB0Iy06kjR7miM1+pFk0edECgMUuo1XG27vKwRdge7
	jMfgex8TvRwWSyfDVgUYzqQprSnMNLqUq52pLvmCuyW05krz4gHcI+MQrHhKIxDhDHKyAd0Ny8D
	/4SccT4eV2dlJ6de6qmJfe8eqoa53OPpykXIzMrEG82effeSm8i9RYvPiCkdNn9SASVsDDYWi1J
	TH3pCogeKShFBTtfmT3fc=
X-Received: by 2002:a05:620a:29c8:b0:93f:2bca:2cf0 with SMTP id
 af79cd13be357-949baa09d3cmr5138971285a.35.1795942161665; Sun, 29 Nov 2026
 00:49:21 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-2-3ab40aa17157@tomeuvizoso.net> <20261026-illegal-gifted-rooster-047a1a@quoll>
In-Reply-To: <20261026-illegal-gifted-rooster-047a1a@quoll>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 09:49:10 +0100
X-Gm-Features: Aa3M54p7GJ5Ss2cjXAcaMR3h4-G0ruol84bIbd8RXtmKmjpssIV0-_V6Q9_Kr50
Message-ID: <CAPsqS2Q=ykF35p-W0QQQYKqt6VoZYtux2QEZU78Ys7gb-1iEbg@mail.gmail.com>
Subject: Re: [PATCH v3 02/16] dt-bindings: remoteproc: k3-dsp: Allow a second sub-mailbox
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
	Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, 
	Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 8:49=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Oct 23, 2026 at 08:39:27AM +0200, Tomeu Vizoso wrote:
> > Allow specifying a second sub-mailbox that could be used by the firmwar=
e
> > in addition to the first one, which is taken by remoteproc.
> >
> > This is required by firmware that doesn't use rpmsg for their
> > communication with the Linux kernel.
> >
> > Assisted-by: LLM
>
> Drop
>
> > Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
>
> DCO mismatch.
>
> >
> > ---
> >
> > v3:
> > - Initial version
> > ---
> >  .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml        | 10 ++=
++++----
> >  1 file changed, 6 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > index 278b88b7f906..d6319c8e96f8 100644
> > --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > @@ -51,10 +51,12 @@ properties:
> >
> >    mboxes:
> >      description: |
> > -      OMAP Mailbox specifier denoting the sub-mailbox, to be used for
> > -      communication with the remote processor. This property should ma=
tch
> > -      with the sub-mailbox node used in the firmware image.
> > -    maxItems: 1
> > +      OMAP Mailbox specifiers denoting the sub-mailboxes allotted to
> > +      communication with the remote processor. The first is the one th=
e
> > +      remoteproc core uses and should match the sub-mailbox node used =
in the
> > +      firmware image. The second is optional.
>
> Instead list the items with description and minItems: 1. Don't repeat
> constraints in free form text.

All feedback taken in v4, thanks.

Tomeu

> > +    minItems: 1
>
> Best regards,
> Krzysztof
>
