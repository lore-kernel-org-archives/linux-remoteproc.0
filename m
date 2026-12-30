Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798640920;
	b=HSKOEPkICDd/8S7wPcKOO4HBh9xDVWzERKRlPTtGi/41Mt6brdTPXLjHhmaYJNblcLsv
	 SePNS61Ng+aP8JonLywoHjyT7t/xLpf3bBlvvZQyTHZ2/And2LdEYVD8BNhgI7RoQCoxi
	 vkyVHrgbxh5leu6ypxAl0ZQdDlMmQsSNxWdwbcCpvPlOWDjzLy+qfP/x/PpAjNa1Uu1Mi
	 BInpL0AUT2TxF2JOvSD28D/ptuCVTJJlH9yDDdXTq0OhCWdPxgwPJ67OqlxjaFJpQqEPK
	 RRdeGMRAzgceLFbRHYWo0BPmfYuppSO1VPv+krT0vB8DWAq8EHdnI3ZzNxNQGvhMYpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640920;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=WB8tkglWgxUz/XgAOrtkf+HMqP9Cl6X+dNrBZNSwby4=;
	b=BquEQDP9XqFj5bBsyXTBrKFzSCkkF6/BWdl3kVSukjKPODopEjCpkyAaiLh3xJP4WUM0
	 HxPF6rivYZBmB+NdZxoHmaRv27+H/b1IBVUNMbvZZvg1ufDhVYXKswQ0whKX/ortSME+4
	 mpQBPaIXuG4Nluw1YCK31G2Uc8VrJ8T20r6nLoE+urHnyv+GbSGuKGCwzk2itO8lR9SAx
	 i+c96LjL5uTaEmZHgszgLXWA8oynUal9q4YUMkDNNXorG5+cmm+A4yX/cj5viO53t8nUn
	 9RMwf/+N1Iq//QlUEFF/5i0/8iIoQcN6z6lkJWDEYtm2jUhG72CXIMw4kUezI2iykMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=RwvPAMgH;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=T6HaV9Jb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.13
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20C1606A31F
	for <linux-remoteproc@vger.kernel.org>; Wed, 30 Dec 2026 14:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C20C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=RwvPAMgH;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=T6HaV9Jb
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1798640919;
	 b=UQBLKm/kt98NJNiI4V+iD9fLh7is6dnpeEHQ8QhEIrfqA012t4a+A+RPcOet3xSRohCUL5Em9P
	  Aa26ixP6gba7rLBr/5ZQHu1nJ1W8zKdPTrdvkLgW2RHXvxtRZBb5dh6z9t4m51daHi9+bqDqw5
	  +eosLx7vKYEmklPisWT/I+8QzB4uQsoOOwo1/ZBi9KElCnsOCYXODBQvp6YIO8yfr+aBmCb0Ff
	  3mH+eASEab8adJxxfqa5KYgwmWEOeQGCLDtve4giK2j5s3hxlq8sM/IL+d13juOVoOJKofGcw4
	  W5dCL9yucpCICbUOb64soZc8rP7Kz4QjUUoJBGfbRvoRLQ==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1798640919;
	bh=gtMoHMIWhLeytI5OTymhR3f/DtdMRLEvcxENMI+2MbI=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=NdxbepSIW9NLWQ7aqm4K0o2n02rdZQq1InStHMACgYb6El6k/X6erYsQqYSuRS6FiSz0A9fjQM
	  bgejLllB/iMQZcOQgItoyGZvk1X5DkiOJxCBdXA3YVZjmTuSnIwPBEbk2GMXE2ARzjUZaWSAsy
	  LLwr/n+ptkP80Wzg0MtjEQgo/f0cK79HdJQjI1JACMlJPXNO0nEpST/FQaX1EHBZzsWw9w2OCV
	  0nwQoDRqNiDze+rkHmUXyIZ1qFC6Uo3C2n921vOz8GRyrlt2tNeHIHIRAW3zbv3PVL3ouR/qJM
	  BhvyK6ggtzdeiiu79rgeUGYxceozPYw00zRGSSFRpn3e5w==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=WB8tkglWgxUz/XgAOrtkf+HMqP9Cl6X+dNrBZNSwby4=; b=RwvPAMgHNAGxkJOntE36XAPxuK
	X//AqyzCjU9bYO9Kf5HFHUM5oZf+WdudYHO6fuchVsxzgBwXfC3nDZd2CNrz7i82ErjtqDf9R/h5a
	ZH3Tz8s7DFKA1orVW/nDqZEE4QEAA1M/vJz78u92JiD36ZwDIytxiZ7H3sv65ZoCxRWo=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-h034.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xiufH-000000099kj-05zz
	for linux-remoteproc@vger.kernel.org;
	Wed, 30 Dec 2026 14:28:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=WB8tkglWgxUz/XgAOrtkf+HMqP9Cl6X+dNrBZNSwby4=; b=T6HaV9JbN6U8R5C4kZmSOT3A57
	XkZZ5srt48MF5Z6P202+2X1Mpb+zHKGBVJBtG7q1oDfqbQ84cFcui8uuB/gLA56LrWZdudHkQQ7Yh
	i2T1awazEtN4+YshpE6QQrXL1raZxLfpocZFW+IsETOqCw/I6yznAToQ7dtpNqqZrPxQ=;
Received: from [87.15.232.140] (port=60790 helo=[10.0.0.1])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xiufC-000000007YN-3QRU;
	Wed, 30 Dec 2026 14:28:26 +0000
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] remoteproc: use sysfs_emit() in sysfs show functions
From: Francesco Valla <francesco@valla.it>
To: =?utf-8?q?=D0=96=D0=B0=D0=BC=D0=B1=D0=B0=D0=BA=D0=B8=D0=B5=D0=B2_=D0=A0=D0=B0=D0=B4=D0=B8=D0=B9_=D0=A0=D0=B8=D0=BA=D0=B0=D1=80=D0=B4=D0=B8=D0=BD=D0=BE=D0=B2=D0=B8=D1=87?= <r.zhambakiev@prosoftsystems.ru>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 linux-remoteproc@vger.kernel.org, lvc-project@linuxtesting.org
In-Reply-To: <20261224100204.67397-1-r.zhambakiev@prosoftsystems.ru>
References: <20261224100204.67397-1-r.zhambakiev@prosoftsystems.ru>
Date: Wed, 30 Dec 2026 15:28:14 +0100
Message-Id: <179864089494.415918.14148921539257199818.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=602; i=francesco@valla.it;
 h=from:subject:message-id; bh=gtMoHMIWhLeytI5OTymhR3f/DtdMRLEvcxENMI+2MbI=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNmmoozPV/s/v+YoanbKbsGnyxzZNamHJHvq3y64uyZfy
 PhKqdrKjlIWBjEuBlkxRZaQdTfu7Zlr/i1tA+MjmDmsTCBDGLg4BWAiuw0Y/orLirTcdpsd/DRx
 8yOpmUE2IhwOLHftJ9n/SbT2vyHycAPDX/FZ2kqtKz9LTrT3ypz2Um/fw3KV26wuoa8ufEtt/vV
 SlBMA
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
X-SGantispam-id: c35607c6a989fdc3fe3ca048682a618e
X-AntiAbuse: ID - c35607c6a989fdc3fe3ca048682a618e
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xiufH-000000099kj-05zz-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

On Thu, 24 Dec 2026 10:03:01 +0000, Жамбакиев Радий Рикардинович <r.zhambakiev@prosoftsystems.ru> wrote:
> In firmware_show() firmware name of PAGE_SIZE bytes (4096) without
> a trailing newline could write 1 byte past the end of the sysfs buffer.
> 
> Replace sprintf() with sysfs_emit() in firmware_show(), do the same in
> state_show(), and name_show() for consistency as other functions already
> use it.
> 
> [...]

Reviewed-by: Francesco Valla <francesco@valla.it>
Tested-by: Francesco Valla <francesco@valla.it>

-- 
Francesco Valla <francesco@valla.it>
