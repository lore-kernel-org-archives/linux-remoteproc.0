Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652096;
	b=gUhBO4I/iqZUuPTTISlwJ/898P2og+/1pNoIrSMqXt8glAd1ATCdcniB4FX3fAhc8Ha4
	 LWT1T/kX4k6mkFh8YnPvlnMroQOB5obZWwKePNPqFHdwhuy+1pfn7tx7ac7+o39QALCR/
	 ROzBN/k9zjaCcxoDC++BMteSUe2i5hYX7qUNg9NW+6buvxbtGHw7nqLH7ooqW8pAHNC5P
	 VLMhKw1LWW0IV5qOGBRehtaH3imHDMi7DwejysVt+slwagtpLob8jh0OhVawGrS8zbBVX
	 it4BPobATkBOhb1TIN+ZiLEpGF6CkXZHZjA7sCnGINuFjF7E4OClPtHdtrJcweFMMvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652096;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=PP9O3nzM7zMK2/d6+zDeUMbdj0DK50QPhz4YhNBLI/Q=;
	b=G5y9xYsE7E+tP+M/45HfUBawwKd9hEXEpsxWj/VmcPGRVfl2AT57uzhd2sHEgZE3J3Ss
	 J0EJI1i74cna+05su+TE0WRh9oeXjpcKq/Pf5XaYoHz1Rkdx5raAGW2axeIwNQbKNUXtA
	 DKlMLWCBA7WoWFkFz1ycd2c/5OWF94dY5XWjUFnM3gBQJcNesJPk0eKb+dY/at7386jaa
	 est9GnLg/s6d9VRBbOgIBPFWRhpSebpBKWMjxfqu1IH66nw0qZ8cyyGT69XtEBSvyrzik
	 MjPyzDHrybblT8nMRqYtIvN4YAVnx4Wn3cr4Hcb/B4M78ahFBroQ/Poqw9dCDRzdmaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=X2vUGPJz;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=TmK+VOn9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.4
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDC8606A31D;
	Mon,  7 Dec 2026 14:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FDC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=X2vUGPJz;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=TmK+VOn9
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1796652096;
	 b=C1SLhCyWDqRybCqEjigbG3NWXhDw+XCPajwpYOyDkgqD0BQWqrzEpN/su9tyxhAVjdhYER6XR0
	  Dg8ytNUJaA12lBlO6yYVCA9E8y/36Ys1tjWrzRlFeJtsNRfexLfkMdhMrxmvvsxwNv/at6ACPz
	  /b6SdLPy8h4k0vC11X2phyIRQ6lhITfPIj6MDllLFij22cCjpsqb7Vv7LASyjKpNjTnX/H+QjI
	  ZQGWUjtf1/gg2Y4IoZ87KpijKmV7HkmQ5DEdFFuNdB3TGHMuayspPABgc7a75iF0rVJsTKFDIp
	  rII164Qjthd99bNII424GObT3nXEM4hBtQBMTLcWFiyEHg==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1796652096;
	bh=Nhw5m2b7SHpt4ntNP1sQ2ynwaeTD1jJNvM3G5wX9dks=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=B0uWN4h/IZRDxWSzQCZtkGqXTc09dikkg+4etK8pNWZ2aFXOU605DXOdm2pqO2y4wPuIMfLpM0
	  jQ7UA8Vsr7+5NWW3DNhmKSRyt/m2lU5GjXmd93UtaCYsqRKU+NHB3RoGI7flDyHnAaH/gL1RCv
	  JfntctsH0IQJPeF1djXz/xAWNJoOZ7bp27RElY/GyJnue0/WDz9ZFQTqpoHamlwuqmm6DGhWFi
	  xUHAiBMKN+guPTm6R3BlqieF3xbShsxvGjIY+iAwvjgr/gHpZ0vGKpM9q5UEldoaApbk775xzE
	  YKWDbrbXGLXxL8GdS/gM5Lpp38Vq7WA7f4+o59h39mTmCg==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=PP9O3nzM7zMK2/d6+zDeUMbdj0DK50QPhz4YhNBLI/Q=; b=X2vUGPJzz9om5lHS3B6lm/OcXr
	P018Q9/X+zu6G68godeOKGmnq5mjx9pb8h0+fH6/oyYarL91rbCwoohtQdKToffuwffbx+SGBXySt
	kUzjhXChQOJu+JTqHmNvVCxDRdk0WrGwLssvT/rJIJ/Ia0hSPOw+nVThcJ0JsgNLy4lY=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xaZHU-00000007Eqb-2mnP;
	Mon, 07 Dec 2026 14:01:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=PP9O3nzM7zMK2/d6+zDeUMbdj0DK50QPhz4YhNBLI/Q=; b=TmK+VOn9T2SZdgf5ZsW9eueHkr
	Qvi9+aWVufvS5Mr2JsgiH6EiD9hOJf8mWH+wyNy0iV4+pEVqHwe6Lak4Vq+01lDsN29IfA8+WvwO5
	u0wtq78cvOJWD73qXZHgrpjv8OXod6CbI/ymecvSCaNdWoO5BQ4QOtaeWQG7h4X+/7mk=;
Received: from [79.28.115.6] (port=62621 helo=[10.0.0.1])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xaZHP-00000000HKf-3cbk;
	Mon, 07 Dec 2026 14:01:23 +0000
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
Subject: Re: [PATCH] remoteproc: k3-r5: Fix integer overflow in SRAM
 address translation
From: Francesco Valla <francesco@valla.it>
To: Atul Akella <atul.akella@gmail.com>
Cc: andersson@kernel.org, mathieu.poirier@linaro.org, s-anna@ti.com, 
 b-padhi@ti.com, linux-remoteproc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261202185552.75-1-atul.akella@gmail.com>
References: <20261202185552.75-1-atul.akella@gmail.com>
Date: Mon, 07 Dec 2026 15:01:15 +0100
Message-Id: <179665207580.333420.11217753279034588357.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=512; i=francesco@valla.it;
 h=from:subject:message-id; bh=Nhw5m2b7SHpt4ntNP1sQ2ynwaeTD1jJNvM3G5wX9dks=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNlie/RSlHqa5u/4vEI/64DmWluWWtHOnyFSHlvm+DpLV
 j9W6ZzSUcrCIMbFICumyBKy7sa9PXPNv6VtYHwEM4eVCWQIAxenAEzk7V1Ghll1p3ljq0rvsz6f
 unxy+1KbUO5Tlydazo+6ZfU7K3nR/hZGhnuBDM9qelIuHFu2f4kI/+pXO285Z/eYVRUYb9vhdq6
 tnh0A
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
X-SGantispam-id: a1dd3cadea7f61c0053a364c2b41113c
X-AntiAbuse: ID - a1dd3cadea7f61c0053a364c2b41113c
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xaZHU-00000007Eqb-2mnP-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

On Thu, 03 Dec 2026 00:25:51 +0530, Atul Akella <atul.akella@gmail.com> wrote:
> The SRAM address translation path in k3_r5_rproc_da_to_va()
> checks the requested range using da + len. This addition can
> overflow, allowing an out of bounds range to pass the check.
> 
> The offset is also stored in a u32, which can truncate the
> difference when da is greater than the 32bit device address.
> 
> [...]

Reviewed-by: Francesco Valla <francesco@valla.it>

-- 
Francesco Valla <francesco@valla.it>
