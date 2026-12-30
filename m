Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798673060;
	b=sU4ZTsE9HJ8GPgUisgCJkSEXJoCG9ZWr4V3HpZno47v5Rfdff3xyBTM5WLUAElry4qG1
	 YmNmj/mru89wc9xiL9xWalTj3FP1UEK04OqwoO++6dyibNYVPcDDgLHUwzGY9VD66bLJM
	 zR6PxaSWk748+HB0hKpeLHAm++h6pGHOX4zYiD8q4xTDp7lHsB4GneIWjlFsVkiHPkmLg
	 loO2q/YFcgluwykht0uQya8WOjiYeof9I5b/02mhp5vXq9DbwoXGyEVtpym9WXWSvVEOx
	 towauE1lBwkqVMPev1+DkqoDhl6IwR5iiMjYskxHVFm5fVse7C3VeY4BF0uYsUzZxgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673060;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=i3sIW1Y51AgfKxIb9U4lWI73oAxXq4oHXa8ww+Serv4=;
	b=f+T0WznYGHgh724L0Mkac/6lWT3hG+rBrNcDvgL4RGT/3iWmdoGwaCW4JLOiaMdrNSwt
	 uAitzPXsb7OBbDNlDMgTmOwa7f0TKnZcOCcKuB+ud7PwAyUbqu/kBeUYFwbq8vqMdS7DL
	 Ks/5sjT+GfdHZF+eSxDS67N+g6OnaE91Cat7wGGOBDAKCD2KyMvd7IjLa4GJjAEJG8r2C
	 WUUHvRBmhFY15AoHwuX6aIVxhbS7HGFoApK5LoJfmJo98sMELxGf4kYuiVCyIMOHHq9ya
	 p5h1VANdTLKe96HNeRH4Jatx+xGSD+5zKRtBGjzHP3MACB5GDs8uC1f3B5Jey4odZVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=vE8PNiHb;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=R78zTvKc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84090606A683;
	Wed, 30 Dec 2026 23:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84090606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=vE8PNiHb;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=R78zTvKc
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1798673059;
	 b=A9ixGXemdxFmX4r8q4wBA+oYPz+TcoH3xcjX9lEdBznDihbdA9ItVVFOmZOIAy4K8XhV00+CJe
	  ohXR+cKWkSQkUT5tv/2pN5FT1HUSSL4lnlgt6lygSeuEmA8iCMzAGPC44JAgXYt96HzyzxlXAi
	  krtRhelnSwsQOxp167NTzaJZizEs0axHlNOTM2awo1U4DLMaHrnMVVJB2vWOwzln13c9HJio0/
	  TnjzbP0rTrpAiCz9k1AnhGJDrop0XPhhsdtrJuv02aRI4PXM+UGTVqKgRl20QPrJAwrvonmQVc
	  WWuv43ADv5St0+9xMxw1AYu8Zulkn4cwabMqLtMJkNxf8A==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1798673059;
	bh=k+m61pmPS3eQv90ZsGGSxZcTcLUhGi68/1lCECjWU7k=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=kyM6ArP3U2wx8eQWyCWehs77fS2ekf9cURdQKlsFM7jtJ47rcqfpbgbgHblrg2KvGvkglSk2/I
	  XuWo7OgDgE/pwomgDcfGIsVQTPfBX5T0JfWTZmr38Dj5oT1hLcxfcAOfV0NEze2v7VwlfktSd+
	  5A9tQXRAbCHyeNymt4c1QM65bgUpNmtuRCMu3xc4I47fcKJ9V+RSYPD4m3NDtmUSLMxF+G9miL
	  B/6hNPtPNCvsF4jaASYGeLBsZQ0HEjYWbBRVu1SlnHD1JOdDWbEnqHrIuJzIIoBBkkv702/vZm
	  mYou2Xogh48ej2CfxtTU+auOHvjSc5YAyPlhMtSA7c1Olw==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=i3sIW1Y51AgfKxIb9U4lWI73oAxXq4oHXa8ww+Serv4=; b=vE8PNiHb1s1gMcXMoncIRuIRGD
	5LrSavrpvLkqvoWQz1RBMUdXSZ95ti01AECIUC1XFf2qSjtZUR4LBUDadNOWwvchxOw+MksDpOH77
	SnzlDK+anINvgbDHiDH9sZk2gdE84SOcxJ5RBwR9HcsuSDgBIyfIt2s/v4NWSCn7SfF4=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xj31l-0000000BjWR-1V4c;
	Wed, 30 Dec 2026 23:24:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=i3sIW1Y51AgfKxIb9U4lWI73oAxXq4oHXa8ww+Serv4=; b=R78zTvKcoO1EPzDP4DtDDIER55
	NugFjjSYzO0PEzalfffWlJobcdjz7GeNLbVg7clcUrQtjYbUFURPWJg6xowCpoiQN9bsrVkv7uvW6
	pXrPagwO7clGfdJNn7yPOwzbeFn0R/OZMeahzznV7jaqVmXjYn3+GgMkjNnysAllIum4=;
Received: from [87.15.232.140] (port=60681 helo=[10.0.0.1])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xj31c-00000000D5N-3ihm;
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
Subject: Re: [RFC PATCH 2/5] remoteproc: virtio: Reject requests for
 undeclared vrings
From: Francesco Valla <francesco@valla.it>
To: Koichiro Den <den@valinux.co.jp>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Francesco Valla <francesco@valla.it>, 
 Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Ohad Ben-Cohen <ohad@wizery.com>, Loic Pallardy <loic.pallardy@st.com>, 
 linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261223044209.2741220-3-den@valinux.co.jp>
References: <20261223044209.2741220-1-den@valinux.co.jp>
 <20261223044209.2741220-3-den@valinux.co.jp>
Date: Thu, 31 Dec 2026 00:23:57 +0100
Message-Id: <179867303782.415918.3147726915797045176.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=673; i=francesco@valla.it;
 h=from:subject:message-id; bh=k+m61pmPS3eQv90ZsGGSxZcTcLUhGi68/1lCECjWU7k=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNmmk6Y7TXN46vDmrbfsrv3nhPguMGYvMnt+RsdIhHtXn
 UHt3blHOkpZGMS4GGTFFFlC1t24t2eu+be0DYyPYOawMoEMYeDiFICJnLrFyLBL+ntGtv/+Hws2
 MghPect2JmvC4orqNV1JEV83von5nqPHyPBa4fuP/kVhzJPn7xL9bz3v4yeGzT+nXVJwM9JfVLb
 pWhMXAA==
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
X-SGantispam-id: f1f8577d16751f2e86b66382eeb8ed9c
X-AntiAbuse: ID - f1f8577d16751f2e86b66382eeb8ed9c
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xj31l-0000000BjWR-1V4c-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

On Wed, 23 Dec 2026 13:42:06 +0900, Koichiro Den <den@valinux.co.jp> wrote:
> rpmsg_probe() requests two virtqueues even if the firmware declares only
> one vring. Since rvdev->vring has two entries, the second request still
> passes the array bounds check in rp_find_vq(). If a pre-registered
> carveout for the second vring has a valid kernel virtual address
> (ie. mem->va != NULL), rp_find_vq() proceeds with an unparsed entry.
> 
> rproc_parse_vring() only runs for declared vrings, so the second
> entry has neither a queue size nor an alignment.
> 
> [...]

Reviewed-by: Francesco Valla <francesco@valla.it>

-- 
Francesco Valla <francesco@valla.it>
