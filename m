Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503982;
	b=N9UQyV9N89ZrJm4ToUNiopkNLAayrMQkiWEa5gDGYrs0tnpV73tvhVx9OMrQqCmGY6f8
	 WawuSUbdtvYowEPNizzEsYztPRv7t+9ZAovh3QGygVScYbYjkcolAA6erac+Db8Sm4roA
	 qHuyKN2gAvaNOjgyQ78Z50ZhzGreFpFw7OEqvsO1/I407Z0EGmih5pHIltxZIgwjPEmBO
	 wq5CXpkOfOtLWjo7pnBONcaZX9E8JVFHhLbh25arXGWjxmaNc0UqH/hjLtGIq/dTBKmOi
	 gmqnoVQvncQxvd5cmSQyCsUkfe9er8ZIy8FxBB8zf3jWYvt50PjrF/oUi9/F8QdrK/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=nxVPa/cHeeO0n0uaFpZqaLLI7midxmBDZt6/fnp6HQI=;
	b=oU+8l/Fq32mjMeiEswXUJeA0Ho3t9d/pGFTmBnenJVWj2a91nFjNjSUb43e8S0zZHCSK
	 xiOH9Qcc86l5MsUcKRKxZaZ/ENCk+kopMTP0aUigqfLb19cXgUk4rTLLorQ/IHqw7qdd9
	 m52JSZ3GqetdX6Mxu81pa0J9d2sv/IZiMTvVRLZxNp94Rf+DR/POLRp5Ek1qk5u+MyyZe
	 JVLEsKAZa1SB74fiEasR885DQYyagppP6UQdXMUbYHXdYvvcdWUJ2eMiq0/CBcNbfrpdd
	 azukWIzEibWIrO0ruT7vFSehWs0bhlG30pP17weJ/76AbHscwlBvMXAMu8FTwETOgzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nBnvhyo3;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F2F606A32F
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 10:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F2F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nBnvhyo3
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so3669115e9.1
        for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 02:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797503980; x=1798108780; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nxVPa/cHeeO0n0uaFpZqaLLI7midxmBDZt6/fnp6HQI=;
        b=nBnvhyo3qcCsNT0WcjquOt4tyM7J5NV4iYe6S91aeS22ptzEdcxD01qMTMxT/zOPkP
         2OrRBnnXI46T5xG4GTU08DEqLGhu1A1f8c60x6v+l8QRuTJ6Tff7u4OeSfk7FiQ4TJXm
         +cljyeiWp7amslr3i5Eh3yW8QW3wOjk1t/LcLO56PA4YYHDDZeo5P/iTNYUCgsXYjD5s
         WElZg/u7TwCt0FZJ4U0acz8Qk5HqJnkaPQ3mXrxYL5Vd0oRZuCsGzo5KA/l9ODhDjxSt
         8EOD7SnZe/paHFnx5vmfRzPX3Vgvo5cGP9Xc/ZgT8ZsOsWSA4PteEpV224wpNMdy+1dx
         brkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503980; x=1798108780;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nxVPa/cHeeO0n0uaFpZqaLLI7midxmBDZt6/fnp6HQI=;
        b=1pXZYR7lD1a2yeeeySdZIvyZgVjgO3dLegeR4FcyHk6DqvGAbVj29QV+R63kiarFSf
         00iBkRq7U1lrDv1PDDb8hLojp2Ngnl9w6J7ByHPRBMVWKqSjR6LjTJypl2Kw+TiK0uE8
         m85Uuis7Ey0Ck3aMrfT5QAmlHbRoK/NElln1VQLpSqOOhd1JY3hPFbhm5Mk4R0TZC6L8
         RLI3bes0LYc0+Un/zmo/sP+rkzNOMFZbeTrsFI2CZbcB3CDIn0BaHS5g7yxyJL4bM2Mh
         ydbhtbswCftWUkrSIDTmeYG6XsW+llX6CVNr1UOZBiaFZsC4VUSQIXfLk+BMHd6xIJze
         Eaqw==
X-Forwarded-Encrypted: i=1; AL+hErF5GGNcazaa1kUVwoNJtr+9KEd+ERDys/tG3bJVK34ysspj0m7WONGJZOaZL2TcfQ/4Rylabaes1HpuXgdjDowb@vger.kernel.org
X-Gm-Message-State: AB4q+uF4MyrGBq2qVXnjZRqpiHsfYOexyd/rmFA2XIZsduKe6vNvOtP+
	hYMqMuF34RrKuQRek3qJj1l94ojurZmngh/p3/dDV3nRHCo1+rfFujSfimXsk8RIREs=
X-Gm-Gg: AZFdTZeThB8GELjq+pE6kWFdeuVD1gmRL28S8ksuq7GNC7ruV1c4j9hOww2hvZriy82
	pxxP86ZpovZT/JVctAdftLD2hzVTb1X5ldMyGPWMMUKr1ItToYBgRjuYXHFjer4V9bDEf0RdmJ0
	yXT6tQbqLktqpVpGE8bYEKt+8LKTHKkFXVZMUOdzt3ZcF0IWSPmbFGcb4jfh47/NCYELQprzTEG
	I0OuRZzXCJ6MIevZshQ4NT1105qFkWHFxkEi0ZBFjcHk6/o3MZjc4vdACi6W7LELGQ7lYzWUqHf
	C24zGpcqpsRQHHOrzToeYqGHQiA2K8DOv0FcpJ6o+NZE+lcxXHd/q6wNHDZDxVVy4tWFpAVtJuT
	R5TZTLUnXJm+bnZ9l4xnPBxvlXkr3sC/919JpkNDlT5tiqoBbw9xj/+UMiI1T0190BYmH5hdtOR
	h/iqXPyc9DhReAYFwXuYN5AyfJFMBSMXFuNxnYY053nw6DPHkljZCst1sN/aY9BhqeX4dQFoxJa
	5FFNU2iL9uWWBAGwaV2FZISQRqtL5OkaDTxAaMxPPd1p5sWddY6YnNigFPiSRBd8lHVjhTIqAWl
	RPBdwZtl0ciF/l635TfaQ++tFd1HPzuuTdEwbf70GGAvQWuF0lhCa1A+AZv6wGE=
X-Received: by 2002:a05:600c:621a:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bd9e0cc50amr23623245e9.22.1797503979034;
        Thu, 17 Dec 2026 02:39:39 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm166391625e9.7.2026.12.17.02.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:39:38 -0800 (PST)
Date: Thu, 17 Dec 2026 11:39:32 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: Andrey Derkach <gabin278@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] rpmsg: glink: set up the endpoint before sending the
 open-ack
Message-ID: <ayO75NMQaQHwvegB@linaro.org>
References: <20261203170512.3597156-1-gabin278@gmail.com>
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
In-Reply-To: <20261203170512.3597156-1-gabin278@gmail.com>

On Thu, Dec 03, 2026 at 07:05:12PM +0200, Andrey Derkach wrote:
> qcom_glink_create_ept() opens the channel first and sets the endpoint
> callback only after that. The remote can send data as soon as it has
> our open-ack, but the callback is set only when qcom_glink_create_ept()
> runs again after its wait for the remote's open-ack.
> qcom_glink_rx_data() drops every packet that arrives before that,
> without any message.
> 
> This breaks qrtr-smd when it is loaded on demand. The modem sends its
> QRTR HELLO right after the channel is open. If the HELLO is dropped, the
> modem never learns about our services and crashes 40 seconds later. On
> a Redmi Note 5 Pro (sdm636) it happened on 1 of 20 boots:
> 
>   16.874579  we send the open-ack and our open request
>   16.874846  the modem's open-ack arrives
>   16.875049  the HELLO arrives, ept.cb is still NULL, dropped
>   16.875062  qcom_glink_create_ept() returns
>   56.881829  qcom-q6v5-mss: fatal error without message
> 
> Set up the endpoint before we send the open-ack, both when the remote
> opened the channel and when we did. If opening fails, clear the
> callback again, as qcom_glink_destroy_ept() does. SMD already does
> things in this order.
> 
> The callback can now run before the driver's probe. That could already
> happen in the short time between create_ept() and probe, and it is
> normal on SMD. Of the drivers that use GLINK channels, qrtr-smd,
> fastrpc, qcom_sysmon, rpmsg_char and rpmsg_wwan_ctrl handle it.
> pmic_glink, pmic_pdcharger_ulog, apr/gpr, smd-rpm and qcom_glink_ssr
> don't, but as far as I know their remotes only send something after
> we have asked for it, so nothing reaches them before probe. No GLINK
> remote is known to offer an rpmsg-tty channel.
> 
> qrtr-smd can also drop a packet that arrives during its probe; that is
> fixed in a separate patch.
> 
> Fixes: b4f8e52b89f6 ("rpmsg: Introduce Qualcomm RPM glink driver")
> Signed-off-by: Andrey Derkach <gabin278@gmail.com>
> ---
> The same HELLO can also be lost in qrtr-smd while it probes. That is
> fixed in "net: qrtr: smd: hold packets that arrive before probe has
> finished", sent to netdev at the same time. The two patches don't
> depend on each other.

Thanks for looking into this. This patch looks valid to me and could
explain why I was still occasionally seeing missing QRTR services on
Qualcomm laptops with my alternate fix for the qrtr-smd issue [1].

The two open comments from Sashiko on this patch [2] look valid to me.
The first one could be already fixed by commit e4a3ce840f78 ("rpmsg:
char: Drop messages that arrive while the device is closed"). Can you
check the second one please?

Thanks,
Stephan

[1]: https://lore.kernel.org/linux-arm-msm/ayOy1PRglNF94bO6@linaro.org/
[2]: https://sashiko.dev/#/patchset/20261203170512.3597156-1-gabin278%40gmail.com
