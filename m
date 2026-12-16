Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427828;
	b=1EPijZUmNiBR1nvAIk7bpznWt1VCb1+ZEkMNnCQQuRXkpUoy2pkDwmVsyF74AZpu8O2U
	 dUvreRE7AJiIdym/10rbzbsIAMGhNzUXdm6ogwyw9pAKntzuS752ozbWtD/s6UHkIH5+C
	 8hLtnu931Kbs0vUFuC8IDI0h7f9OX2RsS0FPRVYMlTx6KWvEzHUoB7kbpB/1T0tL3ejX2
	 vFtJNxutkn+mKlGVCZHs15VCbTeOyES28WXA386xc170pejlOLGBS8xAN8Hc/mZAoWZ2q
	 v4Iybx7kVVRX+C6ABLvLn+ZqlulU2BghWlRyT9ahJFt10eS6j43EcRlftZ7djLYNl5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427828;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Xhhp4LcVamT7ulh1/+ohqujF3x9j4RDZworqbzu0/yM=;
	b=fdAckfIRhfvrLBheCzGe9+sHywaBa9mnwucuM1oXZLMvxr8U10ahim6Qcfe0kW1Jdcey
	 7M756XYN4A7UqhwhQGfaB+VxotpJ8Lsexbx3razeCWLBBmH2YH2Qo+/F3E4MTggxXeT+0
	 irU5j/LJYsvkhLlC0K38scRr5m2Lxq08Ctbz9I1MkaQQLPfkYGM+NRzXSvThZu19oCyfd
	 InVt4ilbnB1sZwJOy6XsmaSljA7HyWC27GiJ9xOSxOsICJ8lEIhGnodh7UERMrIT/6W6O
	 zsydexT6dcnmqDmjZBxL2D4keAeuTc8gVKt9SKCBrnNprKqj7SwzwjVCkGm5umMfxrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaGKV8+M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 08F27606A6A3;
	Wed, 16 Dec 2026 13:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaGKV8+M
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B95AE1F00936;
	Wed, 16 Dec 2026 13:30:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427827;
	bh=Xhhp4LcVamT7ulh1/+ohqujF3x9j4RDZworqbzu0/yM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iaGKV8+MMehP4w1qVjAKtXInNL5EQ4lrsQ4VKSyRLv51Al+m52tLOYD4y2iG2rAGo
	 7w6sDiLwmaPZbAaJ/zXQZG2qY4R4XIisGwH7iJ8NN4jeyPLN1aXvsZRW6ss+hfKOQ5
	 8RiSHu6SBQIq8w4CTDlYvPfoggNz3i06HfvYyG5X4JcHSJ1VOq4v3lDiqcFRDWBxBC
	 VpbSlIzkx0HqpnO+utzJigEv4r9zV/mosX+X34cx3+XWfziMy3oEPBWE7aQ3T31/Bs
	 IFYc0UJRFbXlZ7MgmoJfQ+19lfmlPDjFX/oITPNh+ulMwfSiEre1IjnggQ2DPNOmJq
	 6AD/n8VaI9oHA==
Date: Wed, 16 Dec 2026 14:30:24 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Shawn Guo <shengchao.guo@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
	devicetree@vger.kernel.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v2] dt-bindings: remoteproc: qcom,nord-pas: document the
 Seca DSPs
Message-ID: <4sziltqviwr6sgoux4ppxb2v4ckge2mvecoovlzceuqnsjefle@tuiwahb37uaw>
References: <20261216-seca-dsp-v2-1-25b78e85a4a7@oss.qualcomm.com>
 <gkp6ogzqsoep3dkoljisc6ht3mncz42pcttkf634axqskl2ia3@7gnhyc4rzxsq>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <gkp6ogzqsoep3dkoljisc6ht3mncz42pcttkf634axqskl2ia3@7gnhyc4rzxsq>

On Wed, Dec 16, 2026 at 12:33:28PM +0100, Bartosz Golaszewski wrote:
> On Wed, Dec 16, 2026 at 11:58:20AM +0100, Bartosz Golaszewski wrote:
> > Seca keeps the Nord ADSP and the first two NSPs with the same registers,
> > interrupts, power domains and memory regions.
> > 
> > Document them with the Nord compatibles as fallback.
> > 
> > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > ---
> 
> Please disregard it, I'll need to fix up Nord first.
>

FYI: Shawn's series[1] is a dependency for this so I'll revisit it once
that's in next.

Bart

[1] https://lore.kernel.org/all/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/
