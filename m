Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798673060;
	b=V6L8IyAI3qgEB/EvErjlj1yS5fwjB93Z3/JhuRdxazDIUcVAatB6eh5Iv152LD7skkM+
	 99lJbuGD+lEuEEa5jzXBlnc4fuvgzB7HGcLz4g1p2305lWMiWzSJYSH6HsLa2TZb7OeGV
	 HjzoD3eWrVoXyG9ZoJI2A/uHk0OUxj9iIHs78nQjUw+zk7OgcYze1GDZdIc8KCEmhllmd
	 wMBcrvCB6Ilt4cnUJ51ZMzdn0S6rzh0P13+Gtndxg/TBhIC5wxJr2QWw6xt4Zq3TUo/PJ
	 AFIcJj4KOHJwtcKxwvS7v5LWPGKFQRsyijGLm5gGqyta3ejsR8CMv+zZkgGL/w5qi8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673060;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=LbaieSBlrvp3/XtNcmpL9pcP4O7Azrggf05rLDdx0k0=;
	b=mDdeo/2jYhdKjkvpVVRgzG/UdO90zHZrJaT+9a0Xx8w/JQbh4+9Xt+3gqV8oYsqit9Ru
	 zAIlGCpFCX2HizzT8OnKshN6NdnW/WrFwRmn8ncURmoC70YCrqZouBLLnUtrfWMOOWRai
	 5yW72mbVTtwAG46eX5d9KN94v7tajRBhK8KPvWKmnP46mCgutDuiwa+hKx8g94xLgR+0V
	 YeTEr+5LUPh1kCcut5NIgQor1p4kBBV78gMj8Jp5HpN/Xi0DiJg+ExC88LzXN7LigPlS0
	 CLH+SLaTW15WgV8ctbqA2JLQEqdKesDRYAUCrWtlVRm5CCcz5ialUUJMAeDBAtIfgqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=ewJMaACG;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b="a0/EkRVU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D4F606A687;
	Wed, 30 Dec 2026 23:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D4F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=ewJMaACG;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=a0/EkRVU
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1798673060;
	 b=ElkHFn3lHHvXslGe//N+/XNyIqavBJpyoVyO4o44G7cAwDM/kMyNp+pKdiYENfmNCysetLZ7C5
	  yDhk0oCPu+6nvuDc0rkIzlx52WpASPikEsxe+N7jNMbMbIsvDwN41g04AVHeCGuJ3z+j8Islwn
	  LehZCJ2ORYR5o4sgv2HoXO2ueoxRO3ggaDtPgqYqocXAN/G2zULOuMay0xno5//oHhc+n+Nzme
	  wj3VSuGMCNhptx/ehLlt3AVTVOITNv+71ryhNCqq5KGKlXpyWVdA3g9iXSNXGkvG9XCcDNgJqx
	  IWc1iVNsryogErcEda9b3a8aqgVlC9W4U/iFR5wwqQnizQ==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1798673060;
	bh=j2VW98/dUgckJ9feqfAKw03ECsToeW2mhXIz6+kYINM=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=V8Sf3oPeOVhu8WW5VYHbkfRBHosfNK8lYQcyh4182G1IC017pvGDiFLo7ifn3qJOl8REBxHqhU
	  /sfHFV9rFPpEw6LoAAvxf/Yi/oSZozd3noKsvfZ8ql+3exKrH2CPFclYpiEjwGsK2mmgn2OtYV
	  lsbYRO3XouCIS+NXCF6scnQOp6b/PZJqToEcgCgvpANfIook2KyPx21Nt9Wkd4r/Y4nkKXLlGU
	  x5GsIgC5o4zV/M7yl7AWIrymXiHx4iRHCupDU/e4eRGvHKfonTFqiBKjpHJxf3OHSxgAXzwX75
	  NYOqCAjnN74ApbkO6xkUO8vKF+kuuKDEtOnPnxg4b731Lg==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=LbaieSBlrvp3/XtNcmpL9pcP4O7Azrggf05rLDdx0k0=; b=ewJMaACGbXoBT9LpINlV79wBiW
	8VftdPiEEOcOv5GoFf3nV4BVfkGBtvJiO6W9E4aWOoYsREjhiUciFSTiUO517CybX0U9WuGMHAgqm
	+vtjYdY9SiICvI5VV8MAN7QwMGsAivgjBI1yY8diuWMVtPkxxaHLA2qDWUHE6/PAXDV0=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xj31m-00000009M9k-1ZG2;
	Wed, 30 Dec 2026 23:24:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=LbaieSBlrvp3/XtNcmpL9pcP4O7Azrggf05rLDdx0k0=; b=a0/EkRVUIg6g3uQkRkMlIk699q
	bwriQCJI6/9yX7rfoacNks2hQYCIkkjRllaJCS0kAHLduki/yvINYjSLLowUy/ltT+Soj2rgPVjvb
	KkMbMm1KR9e5QetqXyWV4+/MXfVDqhpDw2TFbPzabniwH94p9iC264hVWC+cJ2zeNaR4=;
Received: from [87.15.232.140] (port=60681 helo=[10.0.0.1])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xj31d-00000000D5N-1oRv;
	Wed, 30 Dec 2026 23:24:09 +0000
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH 4/5] remoteproc: Fix vring placement within
 pre-registered carveouts
From: Francesco Valla <francesco@valla.it>
To: Koichiro Den <den@valinux.co.jp>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Francesco Valla <francesco@valla.it>, 
 Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Ohad Ben-Cohen <ohad@wizery.com>, Loic Pallardy <loic.pallardy@st.com>, 
 linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261223044209.2741220-5-den@valinux.co.jp>
References: <20261223044209.2741220-1-den@valinux.co.jp>
 <20261223044209.2741220-5-den@valinux.co.jp>
Date: Thu, 31 Dec 2026 00:23:57 +0100
Message-Id: <179867303782.415918.13687590007390556529.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1997; i=francesco@valla.it;
 h=from:subject:message-id; bh=j2VW98/dUgckJ9feqfAKw03ECsToeW2mhXIz6+kYINM=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNmmk6bbH91dmt2h6rMufvW79VZ93xyeNzvvX3cgX7Zqf
 121bGRwRykLgxgXg6yYIkvIuhv39sw1/5a2gfERzBxWJpAhDFycAjCRiBcM/0tf2t1au2/arv+z
 RbZtuiljFVo2Ib3uxJdCdu+S0/WW18UZ/pfKRUfd8PL80vfgfuwclyWb73Su1Njb6bFqbt5O+yn
 Le7gA
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: f371ca9f20208dae21e15a9a4d025858
X-AntiAbuse: ID - f371ca9f20208dae21e15a9a4d025858
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xj31m-00000009M9k-1ZG2-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

Hello Koichiro,

> When the firmware requests a vring at an offset into a pre-registered
> carveout, rproc_check_carveout_da() checks that the vring fits there.
> However, rp_find_vq() ignores the offset, sets up the vring at the start
> of the carveout and writes that address back to the resource table.
> 
> If the firmware uses the requested address directly, Linux and the
> firmware will access the vring at different offsets.
> 
> Use the requested device address and apply the corresponding offset to
> the kernel mapping. Keep using the carveout base for FW_RSC_ADDR_ANY.
> 
> Fixes: c6aed238b7a9 ("remoteproc: modify vring allocation to rely on centralized carveout allocator")
> Signed-off-by: Koichiro Den <den@valinux.co.jp>
>
> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> index c267820ebc9a..8dd80089ac4d 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c
> @@ -398,6 +398,7 @@ rproc_parse_vring(struct rproc_vdev *rvdev, struct fw_rsc_vdev *rsc, int i)
>  		return -EINVAL;
>  	}
>  
> +	rvring->da = vring->da;
>  	rvring->num = vring->num;
>  	rvring->align = vring->align;
>  	rvring->rvdev = rvdev;
> diff --git a/drivers/remoteproc/remoteproc_virtio.c b/drivers/remoteproc/remoteproc_virtio.c
> index d065306dbaf9..b47e9c822f3b 100644
> --- a/drivers/remoteproc/remoteproc_virtio.c
> +++ b/drivers/remoteproc/remoteproc_virtio.c
> @@ -157,8 +157,8 @@ static struct virtqueue *rp_find_vq(struct virtio_device *vdev,
>  		return ERR_PTR(-ENOMEM);
>  
>  	rvring = &rvdev->vring[id];
> -	da = mem->da;
> -	addr = mem->va;
> +	da = rvring->da == FW_RSC_ADDR_ANY ? mem->da : rvring->da;
> +	addr = mem->va + (da - mem->da);

I assume that here we don't check that (da - mem->da) underflows because
we rely on the rproc_check_carveout_da() call performed as part of
rproc_alloc_vring(); am I correct?

-- 
Francesco Valla <francesco@valla.it>
