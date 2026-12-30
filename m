Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798673060;
	b=yu75XML0zMU1qKOUPAqe9vmqkTlTG7xzzrrpm59UqZx+pAeEEzrKB1Ujvwq8PIFs6vTT
	 NMh/+OrwGYQNILyJxR+VcqOQKjRlQCP++dFT6teyYcrN890Rt59wJouT6bN66SLkN04Kw
	 GItl5/aKPjOWjjNeo5aKmUx0xnrD9jZ6y9FJfkKP10XM63YRviRTYl3xIwsRJrQs9fZhZ
	 fOx+ShsQeqh3J/FG6mUb41PCKjEHk10pROfwqcqgYcB4fy4bQsO+0ESb67G1mij2iM9r4
	 wld9kQx7phC7BKdtCokQSLsh33P0q987JKWq1JnOt/2dhElnxJYG3+w/fFrvtsBiMsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673060;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=Nfj8CnlZMbQURI4KuNzW2G+CqHxsZ1+FblYGjN0NRsU=;
	b=A3eSMp40aUrDnadRGGrWI7M3YCyjQoD/ckKTcV+Fc5hYSplQQEEPZu8jGFNIxHZTsN7Y
	 dzRO6FWUI4BNYjRSzCr76DZlRRNDuMtvPhrXHKGKPIo5XxrwGK9N0U9H1hU2S0hwLLLg0
	 yVOpwrLPuqodb3KRIxeszb5pOkN9iqUsyoVtEucUWZdodsbE1XgIB+1vhWkxpaIfwvAk/
	 kNxABqjJ21bxGx4wVAmYqg76yAhv/6yOjknBFZw1GTT7Q37P+IS1tUj0ODPGDalS6hN8u
	 yGuTVf+XOjJ5niB4o66pfi6JClqeC3xXp91Zwq91iGsxgkEOSwvehqyqf6alNAJFt7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=uBwEQREN;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=kYGmnByp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.10
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E109606A31F;
	Wed, 30 Dec 2026 23:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E109606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=uBwEQREN;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=kYGmnByp
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1798673058;
	 b=Wn3eMb8+/3MJAv6vJN/AbCWRoaw2VyLblDTQcNaItDfFpD9C6N22B/PA8OibX/rq3RDhe2F/CU
	  gK/Y8NHtRM6AmvcjBGv+JU/eSi7xT/xRrVD9mvf//Kx3cn2saRzwFBt0/qDZ1Eho+OpokWNmZH
	  93Jw7mrTBvR6V4pLtNQi+4vTP9a0hDwD7qXjDaV+D7dHDT5cDcXq8+Bhv4YoqWLSbEDiPwcAwc
	  2TFfz2HZabxQ0t9rmCyz1HQJK3dHjUV8Ab+OITWSOnQOsk/6m5SWyGQMw5/2Jln5yTeFaSWWFi
	  TWQBFlVJloCCOXlSbrULiUhMTIOWKSDT7h9/GWnuodAfgw==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1798673058;
	bh=w5Sidh0PGHK0x/2gyvC9X0nx1MPSKPb/3THefuf+rA8=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=e+NwREmIk1gZkR8YSUCvtitnx3YWc04cbUTnTb+teF2UVzdk7MQ6490GAg9vROyJDYoZHG9R8J
	  GZZjg6h7Je+3Y1zqfGW3b5JxXgKpPTkieC0wV4hJ91zSZ8cZfqdQuYGf+/tqUGFPUT8MDW/pDS
	  pEz2NjJSXtmWqXWpO4q7j7rA51k7bYqWZ8Ij8ecszDgug29Wfi9ei6BSs2GcZwsoeQOPhY1K0b
	  Hs7reneMI9tHylzH5jKI+FLcUVaqriiY8jEtbT6MGxA6l8SHLv6GlLM4cJ4q8wRDxJy3+ydaiX
	  e1e/6v8GXpwSlwvqyWaI4D2nJuuMyv2amdeqa4SL8SPcRQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=Nfj8CnlZMbQURI4KuNzW2G+CqHxsZ1+FblYGjN0NRsU=; b=uBwEQRENMKRyrnfyWPWPSbSOoB
	D0EL1q0Qnz0MSIPfZds0xOfebC3WO8TXVFWaDxH5H1fJgeVpf/9w7T6UPNFfWY4cZnB/sli/wsO5R
	MkRRJ8pvwgEFd0GBT1PDgdjgHaGZpNeE2+yXL6Vl0+pz81/zlU5UyfkfdKC6qNb3Kxp8=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xj31k-00000009M8I-3Xr2;
	Wed, 30 Dec 2026 23:24:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=Nfj8CnlZMbQURI4KuNzW2G+CqHxsZ1+FblYGjN0NRsU=; b=kYGmnBypN0BlsEYLZrO9DmcjBZ
	iTvpO/RL5qlFCdV1VRFK9m9D6OmXTLspw9Edv2ZkxL5LtwN4mXQQP3JrnrTLSj4s5vB1G7C8PrnR/
	B0T5/1rTszbF7S0W5z92zdbaFSqywGB3GC9F7gWVkI3rIBnrb5ywlEghIl5+cFLfusPA=;
Received: from [87.15.232.140] (port=60681 helo=[10.0.0.1])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xj31b-00000000D5N-3L0U;
	Wed, 30 Dec 2026 23:24:07 +0000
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
Subject: Re: [RFC PATCH 0/5] remoteproc: Allow sub-page vring carveouts
From: Francesco Valla <francesco@valla.it>
To: Koichiro Den <den@valinux.co.jp>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Francesco Valla <francesco@valla.it>, 
 Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Ohad Ben-Cohen <ohad@wizery.com>, Loic Pallardy <loic.pallardy@st.com>, 
 linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261223044209.2741220-1-den@valinux.co.jp>
References: <20261223044209.2741220-1-den@valinux.co.jp>
Date: Thu, 31 Dec 2026 00:23:57 +0100
Message-Id: <179867303781.415918.17833566057972044653.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5166; i=francesco@valla.it;
 h=from:subject:message-id; bh=w5Sidh0PGHK0x/2gyvC9X0nx1MPSKPb/3THefuf+rA8=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNmmkyb94TY1+Hf5G7fu70eKL9grm1+xNV3osP15SW/i6
 tvRe/IaOkpZGMS4GGTFFFlC1t24t2eu+be0DYyPYOawMoEMYeDiFICJmM9hZDh4c3m3xiQZmf+u
 m7vWGobqHhfNWbDg+2ztRR2hhf5R1TwM/zOkv3TVebtJ90502y78xGfaJAU/lXf6mYvSnh37cEb
 WnBEA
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
X-SGantispam-id: 6f08923b45909616526427026d9aa7e8
X-AntiAbuse: ID - 6f08923b45909616526427026d9aa7e8
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xj31k-00000009M8I-3Xr2-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

Hello Koichiro,

> This RFC patch set proposes allowing remoteproc to use pre-registered
> vring carveouts smaller than a page. That helps when the firmware and
> the vrings have to fit in the same bank of on-chip SRAM.

This is a very nice improvement for the vring management. Thank you for
proposing it.

> 
> Benefit:
> 
>   For instance, on STM32MP21x SoCs the Cortex-A35 and Cortex-M33 can
>   share the 64 KiB SRAM1 bank. In my setup, each of the two vrings takes
>   up 230 bytes (eight descriptors and 16-byte alignment).  Setting aside
>   256 bytes per vring instead of a full 4 KiB page saves 7.5 KiB. That
>   leaves enough room in SRAM1 for both vrings, the RPMsg buffers and
>   Zephyr's code and data.
> 
>   In Run2, DDR is in self-refresh. With the vrings and buffers in SRAM1,

What is Run2? It's probably not really relevant for my review, but I
like to understand the various setups people use.

>   Zephyr on the Cortex-M33 can still send a message over RPMsg and wake
>   the Cortex-A35 via IPCC1 (EXTI1 line 59).
> 
> About the structure of the patch series:
> 
>   Patch #1 checks that the alignment is a power of two, as required by
>   patch #3. Patch #2 rejects requests for undeclared vrings so that
>   patch #4 can use the device address from the resource table.
> 
>   Patch #3 checks the vring base alignment so that vring_size() accounts
>   for the padding before the used ring. Rounding up to a page can hide
>   an underestimate, but patch #5 drops that rounding for pre-registered
>   carveouts.
> 
>   Suppose the firmware asks for a 230-byte vring to start 16 bytes into
>   a 256-byte carveout. Patch #5 lets Linux accept that request, but
>   without patch #4 Linux would still use offset zero.
> 
>   I placed patch #3 before patch #4 because the offset requested by the
>   firmware can put the vring out of alignment even when the carveout
>   itself is aligned. I kept the check separate so we can discuss how it
>   affects existing setups.
> 
> Open questions:
> 
> - rproc_check_carveout_da() takes the offset into account when the
>   firmware requests a fixed device address (DA) within a carveout.
>   However, rp_find_vq() ignores the offset and writes the carveout base
>   back to the resource table in place of the requested DA.
> 
>   Patch #4 uses the requested DA. Does anyone happen to know of firmware
>   that relies on Linux ignoring the offset?

Wouldn't such a firmware rely on a violation of the resource table
specification, though?

> 
> - Patch #3 requires the vring base to meet both the descriptor alignment
>   and the alignment specified by 'align' in the resource table. This
>   could rule out layouts that work today.
> 
>   Both include/linux/rsc_table.h and the resource table specification
>   draft [1] describe 'align' as the alignment between the consumer and
>   producer parts of the vring. Neither explicitly requires the vring
>   base to meet that alignment.
> 
>   However, vring_size() rounds up the used ring offset, whereas
>   vring_init() rounds up its address. If the base is misaligned,
>   vring_size() can underestimate or overestimate the space needed.
>   PAGE_ALIGN() can hide an underestimate. I considered three ways to
>   handle this discrepancy.
> 
>   (a) Apply the same base alignment check to all vrings (Patch #3).
> 
>   (b) Skip the check if the vring starts at the base of the carveout and
>       the page-rounded size fits.
> 
>   (c) Work out how much space the vring needs at its actual base address
>       and check that the kernel virtual address and the DA give the same
>       used ring offset.
> 
>   Here in RFC v1, I went with (a). Option (b) would keep some existing
>   layouts working, but whether we check the base would then depend on
>   PAGE_SIZE and the size of the carveout. With (c), we'd either need a
>   variant of vring_size() that takes a base address or have to repeat
>   part of the calculation in remoteproc.
> 
>   Do any platforms rely on layouts that (a) would reject?

The only reason I can think about is maybe cacheline sizes? I.e., the
'align' field being quite large and the vring base not matching it.

> 
> I tested the 256-byte carveouts on the STM32MP215F-DK using
> next-20261211 with local patches for STM32MP2 remoteproc support, the
> SRAM1 layout and IPCC1 wake-up. See [2] for background on upstream
> STM32MP2 support. Note the Zephyr firmware requested FW_RSC_ADDR_ANY for
> both vrings.

I am testing this series with coupled with my undergoing work on generic
virtio support for remoteproc. In my case, memory required for the 10
(differently sized) vrings went from 40KiB to less than 4KiB.

I'll report once testing is complete.

> 
> Without the series, Zephyr booted but Linux rejected the first 256-byte
> vring carveout. With the series, RPMsg TTY worked and the Cortex-M33
> could wake the Cortex-A35 from suspend via IPCC1.
> 
> Thanks for taking a look.
> 
> Best regards,
> Koichiro Den
>

Thank you!

Regards,
Francesco

-- 
Francesco Valla <francesco@valla.it>
