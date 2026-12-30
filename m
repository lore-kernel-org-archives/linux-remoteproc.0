Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798673067;
	b=xCNBDhxsxs3uOn1NszKtVMHF0zpo+Npy+vVnoDWuOTMrGdeWZ0esEstvcfVcZSIm2qcK
	 yuGH4Le2lv58dB16RG4jqd3PgViaj6Zkl89AxGeSTOSUC5T1iy4gCPZ+04BExWDh7F1Lx
	 zzC+WAemAfsVGrsnK/Br7eNWWvB9sHFBV9vbv2osmTUa37pOUkodJgzf9SV8yZZyPlI1k
	 sRpb6QQgNZnNzMdVFCtVDNKlJEq6kpnznVb98zTzaDFw3UjFgSg17RKRwlPANlzv+NwHN
	 a98ZZvx4Y2PRCdePEB6laQ4fVkbbebH7h/jr4lFJz+4vU5AcZbVJef+HzUvW9OY93Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673067;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=wWW6+o3IBRTRj37jbu1RHGhJMicebkXDi0cBdoo4N2s=;
	b=a9xIAN6dpCVrw9b4Ia0/sRM9IDdEWt8hSHCR2nblsoBTwHmbr5+bULYJF+0OvoSJXSln
	 UoYIG38CX1E3BmcACTz4NNLQfM0jvig/apau3DELvuWCRR7zc5ph03VVm5u2sDdb4KpLQ
	 qkPudJyKEH1c6v7GAgVpQup2h2BCG4J0pSSVkJKleuQpRvuNxqbhchBBsSYIxI0+3kIQG
	 I7BLw1yUVqUTuS7C96yFsPx9z6gD7IrI3Dvv5980sXyTEawHuc3Syx0EjcZx5cPvlav6w
	 x3HQgJzlfBmbA54mRF6YpJUxULeqV2e0ymW6yjgpAjYV0l63HuIyYsudTrZ1F4fuZPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=S1tf5RCu;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=WImkBtk5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.9
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AAE3606A68F;
	Wed, 30 Dec 2026 23:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AAE3606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=S1tf5RCu;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=WImkBtk5
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1798673065;
	 b=Euc+CZ+p2Pk46dEWwZ3zBY7n1gkzo5QAEtThQ4ANK4Oxx7VHyeotVxqwI3nx0VODX1pskb0fSY
	  HpstJT9gFuyw5a476BgwlFbv33Jx2zGaUSM7ufvLbPyVxxmED0pOGaAcTTIim184zWwgTSg0qr
	  xs1UO4SxTVc9qssDQ03i3gMoXRjvCB68EeQXdjJJMZom+LpQ9BdeiD5kfSovPIcI/8PEGReGSS
	  os0NLmYlkReEtQjC2IAdrOwAIqwEw09eYnHRlnXx0cv+3xDXTx1wma503ykpmX/1KGKEU4MvYr
	  TjRhlgkK5y4jjsfC5OyHx0+c8hs7Qe5mS5rIondi3orWgg==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1798673065;
	bh=inctTeJ3xN9hA0t5TBVecrGyCS85CvGDdvBDr8Wu2n4=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=nQLWV+MzEvExN/DdDTX0qDQ2SsERldSLRPK3UKcnn1zxa9kpnr2wTnjnqUgbSkqaPLPMggGHXZ
	  WTkB1SbdPmtz2U8dGmWgEcQNYNmeseAvawdBBLwrhlBYyPIgWB964B2yoEmJzCNHq9kCN4MfQ4
	  Hefs64YeFLZgHb+fMdY0DkZJ5BsLnRVUj4Z8tpop21O1OC57OmblfZiQ2ZOHmipU9pjBSkbMNS
	  +g9I7CZ6+Fk7kUw/tB5JwqSzfyB+zrPsD8PVVX/WJPazBbOnRQdch3C++3ft8mRgrek2Ja35rw
	  NYHGMaeTSMNrgwgAG6cgtPLtiH2nVC5t65tMf67D3dzBpA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=wWW6+o3IBRTRj37jbu1RHGhJMicebkXDi0cBdoo4N2s=; b=S1tf5RCuJQ/EwIV1HuuHwg9Hki
	Son37M28db1AYqUSh2Ca1/hKWNh1aNR/XNkxlOr/DUDQmLfyLYPw49Hadr2JfLmEmvNQzbCVaA7Ux
	ZJ/xswjVfSQI3DTC10OqaFAhg3XmFS5J8KAjQQexj7azyBrKVq5yE1lNwej1lmcLYmhE=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xj31m-00000009M9w-2QkC;
	Wed, 30 Dec 2026 23:24:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=wWW6+o3IBRTRj37jbu1RHGhJMicebkXDi0cBdoo4N2s=; b=WImkBtk5yxSrWUj9BbNZXcswUx
	0vip6y4+XmgI2Sm5yDvPJN20low2ONRHWX6DdjRYT5CMFbwlLLOueYR9oXOIsPkexpmm6fDN3h8HM
	QSK1tY8dWcGnMjYgY4gS+WSq+xejbv5MeAHSKgYoRLsK4eDgfjSkVnZFQq35LXr/k/0Q=;
Received: from [87.15.232.140] (port=60681 helo=[10.0.0.1])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xj31d-00000000D5N-461k;
	Wed, 30 Dec 2026 23:24:10 +0000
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
Subject: Re: [RFC PATCH 5/5] remoteproc: core: Allow pre-registered vring
 carveouts smaller than a page
From: Francesco Valla <francesco@valla.it>
To: Koichiro Den <den@valinux.co.jp>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Francesco Valla <francesco@valla.it>, 
 Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Ohad Ben-Cohen <ohad@wizery.com>, Loic Pallardy <loic.pallardy@st.com>, 
 linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261223044209.2741220-6-den@valinux.co.jp>
References: <20261223044209.2741220-1-den@valinux.co.jp>
 <20261223044209.2741220-6-den@valinux.co.jp>
Date: Thu, 31 Dec 2026 00:23:57 +0100
Message-Id: <179867303783.415918.4243123798919455340.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=592; i=francesco@valla.it;
 h=from:subject:message-id; bh=inctTeJ3xN9hA0t5TBVecrGyCS85CvGDdvBDr8Wu2n4=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNmmk6afa8ifNXeL/lyt3mOHQm8v64jUcwr/P9s/IOd89
 bpD4u9rOkpZGMS4GGTFFFlC1t24t2eu+be0DYyPYOawMoEMYeDiFICJHDRgZDgt6F8bbaUgY25w
 8evu1Y8SUnau86i8IMA/w1rqhprFv1UM/8w2LH7IvvPVxlahQCmWObOtYydtZ93BbjO5ytfl7Ne
 vs3gB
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
X-SGantispam-id: f1d60479b0848494624adda25bc5e328
X-AntiAbuse: ID - f1d60479b0848494624adda25bc5e328
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xj31m-00000009M9w-2QkC-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

On Wed, 23 Dec 2026 13:42:09 +0900, Koichiro Den <den@valinux.co.jp> wrote:
> rproc_alloc_vring() checks pre-registered carveouts against the
> page-rounded vring size. This can cause it to reject a carveout even
> when the vring fits.
> 
> Rounding up to a page can mask an underestimate by vring_size() when the
> vring base is misaligned. Now that rp_find_vq() checks the base
> alignment, we can rely on vring_size() to account for the padding before
> the used ring.
> 
> [...]

Reviewed-by: Francesco Valla <francesco@valla.it>

-- 
Francesco Valla <francesco@valla.it>
