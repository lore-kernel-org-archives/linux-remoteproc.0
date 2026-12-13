Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797166370;
	b=OUghJl/DBVIgPumY8ooUnJvB5cgt8D/XCoOtZnOb3J1Sx1AhBanf2LCJ9EKJ3xSe9kcX
	 3PBTZ5gmc7GbRhXi5eYhm3orOL6V/cmMi8FK9zgfFroge6PxRVSVngfHRO83H14rsUtR+
	 vfzLSsdbgVe/hcxJB9cewuShoxDk7wxL1uzTg/qZezp+HQiE8NK8BrK2zry9z4JBPWDIJ
	 l0dbQRTJAxWndBMPmkxr5jBQcuqsNiXPHmD42Z2iodRRqr2le86f0byqWbctQ9mHWSfrI
	 vnZc0scmVQH7IAueAhm1K4OqOkTyM9SNCvggi2rA0E0NF1oa7fixDmWRr1p06g+zRww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
	b=KNfdM/RqMVJa5QwAzYxMb5oSSJRlaHiuxNFGgna56HVA2W1xLaJIYfSqr4zSfapohcEg
	 7cYMnX3/+xZmxiC13v+umAdFpQvm/JCBbDKt+2c8B8P4SeT5nCG2GUeOZCPajxJyaYQx2
	 GokfdzV9TWmscHREIa2kC0/c8ywNPrNbRHqMVonb1GuQO6N0zlt0zNx6WsONsVHlghvZ8
	 LwV3aMulHIp+qU1pxeUVIG1FFDpZVqWAKnH8NA8AgVYmVyFFcWXrs0PcYbR7dezaDC531
	 Rg/LlQJAm3T130hyyjJC9wzdFXCbx1hZ0ON2OXFt1+SuwypMpRTsfh+C9pXXt7xlpbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0JBVL4O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406CB606A32D
	for <linux-remoteproc@vger.kernel.org>; Sun, 13 Dec 2026 12:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406CB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0JBVL4O
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4e2ec4b42so12224297b3.0
        for <linux-remoteproc@vger.kernel.org>; Sun, 13 Dec 2026 04:52:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797166369; cv=none;
        d=google.com; s=arc-20260327;
        b=hzTXLHN+brXPqaSHcqBB++bETQHiSYLjRV5aC4jv4nhd+p0LbmMvV5bOV1sIxcuUUp
         gzTvs+T2PV7TIisly5AETcnu6Uzh5FC97pCaRqf6MUkYgXmJuAJzX3uZTzynpshxPVCM
         NqFPs+KHy6PuUg9EiGQP5gHondvcoQCr1LxQW2XMM0tllqZ0Ev2sVSBMSbA95KgVkrob
         wxb0d5HPaXV6qUsfPP0NcyDA8VzDvk2CQ1seiyxCuJCiR2rh0kUB4cBx/CbN5a4T4EBU
         20OJsC5QWLeQVLO/mjw67jtctNywoOul5zCbSSyF9aOauAiCsSdQ29uiiy9r3yZrMx0z
         ERPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        fh=7FS+obvh528Ojm/m81miSErWgQPcHz0V13ZLskORZ5M=;
        b=Jb5DVA0JqbOOI2BoR724pTZkTAvTKuEqRsv37uMrjfPRAMh1sHF85l2VyXnGMx+uLz
         73nnMlmd8NYx0smhp7fyZ4IWw75zHZbtxXruqzeRK0Uqx/+HHM7gfQ+4RjfXMJd3/SFr
         JAOpk/jnFuiuE9xNQB73Uw6lYe/eEkpwZphXu2gSBVyTz5tVupOYvcxnNyzjl8NSzADx
         CyBijwk9WMdeGAkJfZTEGMapOuQeeOApZWNreeZDo+yUQmdd1yQsddeqGbSXfHKYTG1v
         M+ubh5Jd6CWq6WBe8xNIyptuAxTTgSiG2LQPGbdxaHGyK0xI+OijzMxzblmG4FZhOEaz
         YZJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166369; x=1797771169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        b=f0JBVL4OMxpwj+Y0SYcn8bdZpChfFkRcaYk3dGHcB48dusbYPKCZdx1F+ok7ZXuaQw
         ExJVrpNj8b7rttwl1PCtppekLcDBxOB8iIlS83iXq5rp1+HgNoGiWY7xGsrYLjgmQ/+G
         MYMLgjnFWzokQJf0LQh7v182kdlAjOrDA5DRB4QE2DPQhMblmDRPjalWf5mLXrFVrfxQ
         U3xN4aEK1mQe3+swRmCgm//RWSLI3oofihSoP1lef8XFdPxfKIMvXHvj0hSB1e6Yxoft
         5kQSmK594CNf7LB2nFZlykvhzfF6KQs/F99zfJifUO8KNxX6rFCHeUBHVSbypvVRyKvg
         o2pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166369; x=1797771169;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        b=GItgy22DP5yiKRdI2ZCS7s2ZT2EGyhVgfhSHHHu/dn3KWMxWiR6K1Brxjr5V561Rdi
         4XRQcq0kLcxErF31qP2dFDnKzE4Nuei3Bgo+RlUMT62G1+9uKC5fbR7WWpnRtuCZHMPr
         mhuMqKaiG185dtt4g+SCMDR41W0vYuVCCuiY1Mdq6tB8J5AgYubb/ZVZfwPqQpjcJWLR
         3xGu6rL2oz3Xg3YQNH488OoBwpcuYzIrGGYnCQY0nK102ODlf4cX3RfBZarUQHQ2rnxt
         FBhHzUJGCFNdLJ1LXDbqDEUx/cmRv6wM6P0brVdGESVksCT0Y/J+HoRpSdepqBHWTVnD
         nlng==
X-Gm-Message-State: AB4q+uH2NBLQvtWTe8JYzf1WKY2eTORqJGNc68ehbe/nxc64WfW+nvI2
	nqP8mJ2896M/iAmng7sMw+sZFhogAow3fqJ/Som/XWU/omszOZkxpFV8/9MvwKgXHQl4wsRjhGh
	KdKIuZEgJHCgEj0560g+VZaK5J8lQdRvSR93w
X-Gm-Gg: AZFdTZe8FfgPECJUF0inxMnT3eq+zi5Tt69Fl6wcvSYj/H/K4fEbp+/qP2sa+2zzFmV
	Y1l/P2Ec6nuv8DlOjVgsJWYN9PZKcSya53cqvTbl5SY0J5PXyAYRqTZc6oFlSRQXlS3TdQ7jZLE
	HnhdqNR10B0Yx9HM0hQnWk1Lnhq3ErtZp1b12Ah33SMUhlGgsNcXmnjzynUQZ8zHBUQ4D+C8Q5m
	BtCBKzn67mOeqVHm/5GKfERp0c/kH26NpRYiYmNKUxiXut2asbwVDaiIL+vNHYVocr4qyWQoWQC
	2aayQkwJOu/5M8qsJNJXvHzKDQa8sjgp3x9eXRyx6ZfWR3H32W9VE4pH4l7aW1NkmCNdYoxdByx
	GcQy5hRtfOnR71fmc/9KM/PSJSuhT53zkyQQ9uBY=
X-Received: by 2002:a05:690c:6e83:b0:8b1:7346:f1a2 with SMTP id
 00721157ae682-8b7777fdce3mr13846567b3.28.1797166369171; Sun, 13 Dec 2026
 04:52:49 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-4-prasanth.padarthi10@gmail.com> <20261207-tweed-excretion-df315bcd8634@spud>
In-Reply-To: <20261207-tweed-excretion-df315bcd8634@spud>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Sun, 13 Dec 2026 18:22:37 +0530
X-Gm-Features: Aa3M54qsDsivLKZ0R-xL-YVMVH7-0PZvOcxsbCxCLVIlRlIdGLMngsm90yZaQ6c
Message-ID: <CAMFFDGi3TQcu_hVQ14oGzUjPEU4JUwvaz25jfQLXvvHeT=_2zw@mail.gmail.com>
Subject: Re: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
To: Conor Dooley <conor@kernel.org>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Shuah Khan <shuah@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

You're right. The RFC driver doesn't use aspeed,scu to control the
SSP. I included it for the planned reset and DDR-window setup, which
is still gated on confirming when outstanding SSP DDR transactions
have completed or been canceled. I'll defer the required property
until the driver uses it for that sequence.

On Tue, Dec 8, 2026 at 12:27=E2=80=AFAM Conor Dooley <conor@kernel.org> wro=
te:
>
> On Sun, Dec 06, 2026 at 11:53:01PM +0530, Prasanth Kumar Padarthi wrote:
> > Describe the SCU and reserved DDR resources required by the AST2600
> > Secondary Service Processor. Keep the lab firmware layout and window
> > size policy out of the binding.
> >
> > Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > ---
> >  .../remoteproc/aspeed,ast2600-ssp.yaml        | 35 +++++++++++++++++++
> >  1 file changed, 35 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed=
,ast2600-ssp.yaml
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast260=
0-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ss=
p.yaml
> > new file mode 100644
> > index 000000000000..abc9496f022e
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.y=
aml
> > @@ -0,0 +1,35 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: ASPEED AST2600 Secondary Service Processor
> > +
> > +maintainers:
> > +  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > +
> > +description:
> > +  The AST2600 Secondary Service Processor is a Cortex-M3 core. The
> > +  system control unit controls the core and configures its DDR window.
> > +
> > +properties:
> > +  compatible:
> > +    const: aspeed,ast2600-ssp
> > +
> > +  aspeed,scu:
> > +    $ref: /schemas/types.yaml#/definitions/phandle
> > +    description: Phandle to the AST2600 system control unit.
>
> This is listed as required, but has no user? Something is off there.
>
> > +
> > +  memory-region:
> > +    maxItems: 1
> > +    description:
> > +      Dedicated no-map DDR reservation for firmware and data. The DDR
> > +      base must be aligned to 1 MiB.
> > +
> > +required:
> > +  - compatible
> > +  - aspeed,scu
> > +  - memory-region
> > +
> > +additionalProperties: false
> > --
> > 2.47.3
> >
