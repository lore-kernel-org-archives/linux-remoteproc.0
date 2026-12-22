Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797924131;
	b=eKCbI2yPtcdbh6roaHAnWegHRaifjLvZDBHTAOEnWf89O2EayiZJ80rqfAV65loKZeJM
	 KHeL3P7evAFkTVp1P4w2tXiAm7q195vyv0YJ4uZyAXDI9pvYCE/CG/sGCfFjt72RRUsur
	 eIh9t1hwS828izVRVsRNFNQ0w2VJ+RMD/bbx6VKgnal7zZKXCIKi6SBk6HJu4AF9MPauY
	 AiQSwjwXQPsHIraUoad1nzmO6WO3BsgbrOCzpRwtBZp8imioV9t+V8tSjR0uaWYvomHMc
	 BTpAmRliHFlJqIUeBAyEhz5YCWF08+nnDGb8GAzwT93tRZyENsV5t80Ddza63eRoucw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924131;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=/wW6LSmdCCVXQBfCZIHiNDBg1V2oetQfrpkzmyoSloQ=;
	b=T+XXhjHHrBOu4M67BPR48Ag31pjP8vgIO82kclqvn2QyLTCjBmeKroimtF8SaPP92Yra
	 7nzAZNpl8E+PkIisd6ZDmxtlYNzN/KDzEOCFx4CB3MuoctBIL4itJ2eQAtr5CfPYUtxuA
	 RPjXNTQkqx1Yf7Sh16QW0aMkePLLRtohRHhpoVBjiJ8z6Jk1UQVU3IbeRf6ixxLGBa8fU
	 LiMuCb8d4UHTdBznp9eF18PI4UoINgsV+xq0AYIeH4DwEnq1Mg0sz3UAdwOYoijtI2SJl
	 HY1tYMDSyu4hdVwBikfH5E53KmxUBK9wXLNE0XRU7OdcKS2oZctKtxjnz6Svo7LH7Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=A3SHBq9A;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=MhKDH89R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.3
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918AD606A688;
	Tue, 22 Dec 2026 07:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 918AD606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=A3SHBq9A;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=MhKDH89R
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797924130;
	 b=NXGFMZsWC45sxkGp1PrZpbSbLgCZURR1GInUbgzkLmUopiSziE2uQcUKiE1yJBDQOF1ppwaUdQ
	  mzduZHT9uZ9r3FuqvrKRHHCpsqQNQm6GC+r1CoZHU/YWqxJQFW3Tt0ofb5BgjhPdG2lYWE67yR
	  +myjxB5Z+KJWKFb5IXrozPCnzdsGeZt3fSJMSG0FAAIo2dVxHhCK+9LLMsCZcHqCTMT/WM/pCV
	  RqYRc4MnELzSHvbgdI7fINnMbfwEvEDDimFQqXUg/2OjQ0InklYRRIuBTBJ5FWI3kQWx/up9vk
	  1MdWira6c2s71FIGaUmrZAM1oeAB9XweJ5FHuQxCivU2GA==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797924130;
	bh=STXYl3Kpqu7LFuQ8cNAeW8M9fGTKQznhihns183zV/Y=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=yAuRUVg2UzjXmeH7L4Igf2o45dNO5/4t+YC4MZ45YXQdnZi7JNK2nRk/4cO+NXeM6FdirVID8f
	  qWBXaR5gmsDkfrc+VLRIrmal20XBvOq7J/Bvwyiag5dAWD8pX7QZln/WH8H02JQ6T2WCn5URHR
	  yezspxWCd5HinM3e6CPOxRI1Ru+l2qskLJAuy1U+L6nlTeIlZnD/7r5yb0cyo3NiPeND4v80U0
	  66gL9Pb19nde3jSIsXl4i6aU/NUKpk+PCvIxZLz4xD41SeM2DowgHBgc1KxhKcFhmw/Zmv5mXW
	  tAcnMISmeD9ij5snTtrAFUVXxvdfcqiBJs3bhOUUtbUjEQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=/wW6LSmdCCVXQBfCZIHiNDBg1V2oetQfrpkzmyoSloQ=; b=A3SHBq9AoGxXgDvUlCqYaU/9Ie
	jsMqTSv1CkG/k4B70LHTIsQovY1f052YGOOzY+oTRan/+igpWK2YtOlCswC8CIuEp9hTS1WLRMv3b
	5+gRgjr0ERUluBvPX50FhtQEEy6n8GFZFVhZhlwiJb0RmSXPKwUuflfbwGh6gtf2pU18=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xfuCA-00000004FTN-3T8T;
	Tue, 22 Dec 2026 07:22:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=/wW6LSmdCCVXQBfCZIHiNDBg1V2oetQfrpkzmyoSloQ=; b=MhKDH89RDWiZAXY42k0Yzl+IEt
	BKGdCcAEls/Qh0vW69NPQiuAoXrQ2IRSwEX1EG7WvSgn63Ge+AOS9OuNyNAq0/bDeebVQOJmhfKMT
	WFJkWt24wVxRa6wq5JVLnw3OEV5/YBLGCY/kl+W4wUSPG28XR7lH1TrEIF8HIXo5stjw=;
Received: from [87.19.38.227] (port=64915 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xfuC6-00000000JNZ-1Qwv;
	Tue, 22 Dec 2026 07:21:58 +0000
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
Subject: Re: [PATCH] rpmsg: virtio: Set vdev->priv before finding the
 virtqueues
From: Francesco Valla <francesco@valla.it>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261222034407.1212056-2-oss.patchbox@gmail.com>
References: <20261222034407.1212056-2-oss.patchbox@gmail.com>
Date: Tue, 22 Dec 2026 08:21:52 +0100
Message-Id: <179792411273.949893.4211972447018136629.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=578; i=francesco@valla.it;
 h=from:subject:message-id; bh=STXYl3Kpqu7LFuQ8cNAeW8M9fGTKQznhihns183zV/Y=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNlaqqLfk34dP+v2SErg0vcHUT9NgnjcLu+8l87ecv8cZ
 3/KknjljlIWBjEuBlkxRZaQdTfu7Zlr/i1tA+MjmDmsTCBDGLg4BWAiaWsZGd78MDsUXD1ZbM6z
 2S6z6iJd/RbO6pY99I7nx9OjIYcL3Jcx/LNjTZ2RFn0utd69940009aby30vXDL3YzlxVuD5qwZ
 pXwYA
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
X-SGantispam-id: a63431f7ecc2acf34f4d946e3eab47f9
X-AntiAbuse: ID - a63431f7ecc2acf34f4d946e3eab47f9
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xfuCA-00000004FTN-3T8T-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

On Tue, 22 Dec 2026 03:44:01 +0000, Yuho Choi <oss.patchbox@gmail.com> wrote:
> rpmsg_recv_done() and rpmsg_xmit_done() take vrp from vdev->priv, but
> rpmsg_probe() sets it only after virtio_find_vqs() and after posting
> the RX buffers. A device that raises a used-buffer interrupt in that
> window makes the callbacks dereference a NULL vrp.
> 
> Set vdev->priv before virtio_find_vqs(), after the wait queue and
> locks the callbacks use are initialized.
> 
> [...]

Reviewed-by: Francesco Valla <francesco@valla.it>

-- 
Francesco Valla <francesco@valla.it>
