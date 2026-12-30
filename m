Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798673064;
	b=UHndoMqLkSw0Ae4S6inhzl8iFq4prXSLi7pZNXWBuh9JTKUtvcMMp08Y1zcRIUJ+QW3u
	 DLkq2gsHoBwojL8uPUHxr4cegIC1i8HxIXPPI8t3X7aj839GJJK4fv6cTC4gl58ZWJsyk
	 fRAAsKhGzgM+9xiYCCCZ90y2r1fSRw/PwoLhtyqzUv3cjH2zj67z0Eozz4yQiqBw2yl2Z
	 7MkMdUcjQo+JCuOT6+8HyjdPsTCj4WW7lGsQGGb6UeVAHCa7pgAIxRkWyokspazWBsMS/
	 y7qkLlPRy+iPXXeWm2ShJhWjnBpvCm/oK54DbUQqVxG7XZynnJRQoAHANWZm7qZzZIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673064;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=0wesFErO7TqqIZaqZVLWUZ8k1i+bP/jfhptIEp5ytCQ=;
	b=DQaP5WX+M0cdslB0kc+pXi23Qo3NfFfRt4x3YfRObk6H3oaWLpi63j6l4/ZHYP8/i6cd
	 5w9sC+nLmFLO6/9zjMLclwMC6A5GmfC0cKjo1LsxR04I008XPHIwHDuucH3Ba6ynWuFKy
	 tINbyui33BUSl0gpJ8i8DxUVrCQNsOJmM08h4688ixzwpHuuEkGyDfCNSkm3FMtQeASaN
	 lSiCAHHlwntGyaJoiACL3HNrrvwP5tmw0tV588QgwtyPiFn2elmCfpcndCBISEu/xdGdm
	 Uyx7PG80zipjIP0a0c6vusXqkW3YT9oHDOdRH4HTrb/lSAsddtE0xaNLwz7FeCeFrrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=cOtaVldM;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=nOczBE8p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.4
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE1B606A684;
	Wed, 30 Dec 2026 23:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE1B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=cOtaVldM;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=nOczBE8p
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1798673063;
	 b=j8O4AHsqQMuI/thRdgkPF+xo3220RbzF4gMnK2ETzHufg0cOb9VfYnb1w07ozo8viRfPtg+CYT
	  Dh75uI8IS6kdfXjpzeQIR0Y9/t6LL8gLK2s2MWoha05wgbXLG30LOKHVZ/S2v0ZkaYr1XNKmkU
	  MPoqu08hOL4rrPO8watreBKq92mZUA5RgtsVrcQPe0hZnPlvRY9f5zFg5bR9TPSUk/FWz88Trc
	  y36vEZnd5Zu12jxuwZHiwHdcVKamThroJKMPcvNmtrHN3S2DDhjoY2NPRP8rYdV3Cl8MU3XLMB
	  pSM50Tw0U+GE9FVLqVjX+pJLzymFqK4EDy1jUv2NxWF/8w==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1798673063;
	bh=VC6HcJ3zOVig5yfKcRs0vixkrv51NeZlso1ixX+7+ho=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=hK/OehNN9uQ3Lug8oKaGXmfG4MNCuxSzy77YzEbE8CLpow8mA6IJgpBo5U+ccLD5+U5j5a0tiZ
	  +VrGNX1kfcWIPYLfi1yEJXLsxatNaQpQ9ZPjEXnlZNxzQvsq/cCMuQBLGujkKUCB0SSdmV8AQp
	  7q8JK9yLeGspTaYNCmn2OZMm+QwhxOzUa6rhjhF0gERg01NWVfQj6Pr9NrrQOKWFu0BIPwC8yn
	  IW+sUMrJYWCAoorfEBKHG9bJU0pB0sGFawPdlZcrGEi8iAhtGmOfpGZadwfZjNHl9uL97JJpeb
	  ekS8Scrz++imlQZXbkUO/+T9+H14mwX2vRm8JzV99m6+QQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=0wesFErO7TqqIZaqZVLWUZ8k1i+bP/jfhptIEp5ytCQ=; b=cOtaVldMwTSeSgQ9d6mNKLNv5K
	+w7hmr4hGGzydsnvKaEHP93jIHtmYFyYuVlvrGREu8+SrOH4/PgjOVA/1mBZhANe+JOQPSHZaywJL
	/yMlvghhcI0yNkBuF5mbyKE7GwdZ3X9MZ9xrU8YbyzQ1HoHrFMVC+5gU7fSCUZLHdhOg=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xj31k-00000009M8U-3jR8;
	Wed, 30 Dec 2026 23:24:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=0wesFErO7TqqIZaqZVLWUZ8k1i+bP/jfhptIEp5ytCQ=; b=nOczBE8pfBr3sqZGmF0oVA/c5a
	hjAEG7uN3MaxEeUh+qnb6e/pOQ0uAtHufeOMTyKHDYGdp5GdWDIyq9Wl8sgLBeoblc8k3Hj4s2QkG
	uEpCCfhvXtylOQm2bXaZbUjrp2k2CU1LoKQ2o9bNS87zreW8qnMVzrBIMNvRs8dce81k=;
Received: from [87.15.232.140] (port=60681 helo=[10.0.0.1])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xj31c-00000000D5N-1R5d;
	Wed, 30 Dec 2026 23:24:08 +0000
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
Subject: Re: [RFC PATCH 1/5] remoteproc: core: Validate vring alignment in
 the resource table
From: Francesco Valla <francesco@valla.it>
To: Koichiro Den <den@valinux.co.jp>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Francesco Valla <francesco@valla.it>, 
 Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Ohad Ben-Cohen <ohad@wizery.com>, Loic Pallardy <loic.pallardy@st.com>, 
 linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261223044209.2741220-2-den@valinux.co.jp>
References: <20261223044209.2741220-1-den@valinux.co.jp>
 <20261223044209.2741220-2-den@valinux.co.jp>
Date: Thu, 31 Dec 2026 00:23:57 +0100
Message-Id: <179867303782.415918.10935510458570226839.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=639; i=francesco@valla.it;
 h=from:subject:message-id; bh=VC6HcJ3zOVig5yfKcRs0vixkrv51NeZlso1ixX+7+ho=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNmmk6Yxr54rnTn9zunHDB6l75O7fLPypxXK60pesevK+
 vCQMS22o5SFQYyLQVZMkSVk3Y17e+aaf0vbwPgIZg4rE8gQBi5OAZiIujEjw8GWvw+3nGjfVlEr
 z5j9WHHm7Im8Rpsl06/fzD107Ib0zsmMDEuD3vN+r6iOtdeY8O30k59JSUUMEyszgj5+mlW99ex
 zRk4A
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
X-SGantispam-id: a3d5a1443d86dfc60fe1f94fbc1fda23
X-AntiAbuse: ID - a3d5a1443d86dfc60fe1f94fbc1fda23
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xj31k-00000009M8U-3jR8-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

On Wed, 23 Dec 2026 13:42:05 +0900, Koichiro Den <den@valinux.co.jp> wrote:
> rproc_parse_vring() accepts any non-zero alignment from the firmware.
> The bit masks in vring_size() and vring_init() require a power-of-two
> alignment. Aligning to one or two bytes does not guarantee that the used
> ring starts on a four-byte boundary as required by virtio.
> 
> Require a power-of-two alignment of at least VRING_USED_ALIGN_SIZE.
> While at it, use %u for the queue size and alignment in both
> dev_dbg() and dev_err().
> 
> [...]

Reviewed-by: Francesco Valla <francesco@valla.it>

-- 
Francesco Valla <francesco@valla.it>
