Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797923912;
	b=Z1/kJ29qdIOYuNoPKBOltLxkADfzCCFTQUBkvAdUpEtiLn1NM6C/X/jumXDIHro2opuU
	 Q+kgl0ym2ePGVTg7A11NSNsz1EieJ2m3qOpRLubk1wnbt7/PCun8I508B6JqZWtAO8IoP
	 QHKURb7Cj2UB/vixOKBzt3dSYYxb6Ewrm6MPMDNbeerQIKNrh2ZHKK3vQLUiMmD/MgjWn
	 d0fh0jep+aHfJDkWF95vbbL68AaHS3tEoCGxJ5paRnyFtd5QCSAE7XIYSO+Uq9sD7A0if
	 PpJ2l8EJV3Z7zPFEjVD0VY2dOqwUgAIivMuvX2/09VVYmXyGY7ETXyKlpp7fhumUlUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923912;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=UVrffefQYEQ+E2i3PUm8cvRCMBXyzqCUEg2r4x+qJtA=;
	b=QgWQhV5SkLcXZw65Rl01cAk0/foP+rxu9X1bmIL3wjRIlrcpL49iv2wEJNQp+nhk7hSW
	 gtlLytgsbPGKLRfULHaHdG8tA/bHmVqnaqjUi5gLrtev2gsRR4UOUcv43shc3QsZI1XXt
	 rMfTVDKBaLj9vHoNrqB7VJPxGIA8ea0yLhYmx+pQ2Nfc8RslkJZOLVYy+NIsbtG5GW1/s
	 XlPUWoJMdJIISbUJ11CdBgi9W1SlHPraWQxnOYrqRIt5sWfO8NKb+DVxkA3lHyjhfMchO
	 YEOd0eRThzm3nrv7rZzdRD60Y5PFs4VmAfqcA91K+O5CoRY55AezDWcG/FDE/gxz58A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=Rx7gP9O1;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=pnDA7RaH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.12
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBB8606A31A;
	Tue, 22 Dec 2026 07:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CBB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=Rx7gP9O1;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=pnDA7RaH
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797923911;
	 b=KH7/wusPxNTv3xQ17fAuTQwApQO7UIPNYlmegdGooPKFIY7cAXPAJAWQHq9+m3iagwifKJLeMJ
	  XcoU1Y1qwRQMihzogZog9ipQFpn3j2pymPSl0gAUh1ISlgMHsBjewx50B4HRY5VThP+0IH+gAv
	  zSZrpuROgVUMQUTv4IE8c4UihPWPwHRaIz/wRXYeTJoSkiQF16iSklxf3QlqEV9v6+l8yYvypg
	  22OfLdOsAEX2VwlpGxHs233wG1PHB9+Cc3xqVS+xE3RMNU3zPah6+t2mdvtFveL3tpnaZBXv3L
	  VCINAFSIN1bL6GzoPQaqLTaX3NOKlkWNWt18BXHQF1jfvQ==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797923911;
	bh=KqgmTRFoZ/s5Us/QfWzXkpGRhdsje+IiwfDUodTq+mE=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=vBK/G1fp7YzxwSznumUJdDGxvtKZD/fltTFWWxYWieQ2DaWA44J842MFsIFQUbAEZ5a78bb77v
	  zkPsfDtOXRrwKFP7zfg31WzewWNRV+asq5eltFXgx8Nz3FXmLEXPSw1N68YG4n81yk8BkjbwqY
	  q+/Whuf7eKM13wngSpsZnG2O754Ti5S4bYAxD5g6HO9rGL/rzRkiw+y5gHP2EDzV2fb2WK1YvZ
	  7KQ9jpNGTqcM/P11PRSMBsxGaA8aw9WTNRPJok40n5q9ovqYFRoKaA3CXplfDPszGSNOVTtlGw
	  9w7zMPJUYh/zH9Q2ZElj5vI+IIzHCqCOFder7C3/bl2B9w==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=UVrffefQYEQ+E2i3PUm8cvRCMBXyzqCUEg2r4x+qJtA=; b=Rx7gP9O18jfvo5uSRJYbNeHTJ3
	YcBafypm9CXhDn8Mcabsd5K6BfIOL76lTiWXhSJusYWVneWK5SH6l46WgSvQB1uIwb+faLwC4Pz/n
	SoOrZH1xaBluFEbIJbdpK/OHhFaH5pxjyXK23PhLKtwU+dwbTPH4gImLX/i1WEM+82wU=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xfu8d-00000005AK7-320t;
	Tue, 22 Dec 2026 07:18:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=UVrffefQYEQ+E2i3PUm8cvRCMBXyzqCUEg2r4x+qJtA=; b=pnDA7RaHnd7/6XFbZP+fssTy4e
	PCHyTyMZq7vJvV8RUVrDKqSFoaNgclUaz7994m7HQNuLIU//02ZM+TnZtth3LvW3o4d7c5BDh9mDN
	OYS4KUmY79L3CPxeSSV3UyiwIIsbVYy3LKHQDg6A1k9lpeXDAnCCNTQ3SbyHtDzdp6s4=;
Received: from [87.19.38.227] (port=64428 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xfu8Y-00000000I8D-2XE9;
	Tue, 22 Dec 2026 07:18:18 +0000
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
Subject: Re: [PATCH] rpmsg: virtio: Reset device before deleting virtqueues
 on probe failure
From: Francesco Valla <francesco@valla.it>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261211220733.705932-2-oss.patchbox@gmail.com>
References: <20261211220733.705932-2-oss.patchbox@gmail.com>
Date: Tue, 22 Dec 2026 08:18:10 +0100
Message-Id: <179792389051.949893.8577012623314126402.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=569; i=francesco@valla.it;
 h=from:subject:message-id; bh=KqgmTRFoZ/s5Us/QfWzXkpGRhdsje+IiwfDUodTq+mE=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNlaKqZsRW73RBLC3VJvhG/6Y2G77pfWOd8DrYvCmfsqB
 JMyftZ1lLIwiHExyIopsoSsu3Fvz1zzb2kbGB/BzGFlAhnCwMUpABNZbc/wV2C/xcZJzasPnE97
 GsbDuFK6sfPZxFceRQ+3y3deuhga85KRYdNRzSX867nMlPd/32cSWJdi94tJS/2dmMlcl5rc/W2
 8/AA=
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
X-SGantispam-id: 1aea90328d70a564f1e98f14aef1df8a
X-AntiAbuse: ID - 1aea90328d70a564f1e98f14aef1df8a
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xfu8d-00000005AK7-320t-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

On Fri, 11 Dec 2026 22:07:20 +0000, Yuho Choi <oss.patchbox@gmail.com> wrote:
> When rpmsg_probe() fails after finding the virtqueues, it deletes them
> without resetting the device, and the virtio core does not reset it
> after a failed probe either. On virtio-pci modern the queues then stay
> enabled, so every later probe of the device fails in setup_vq() with
> -ENOENT. Reset the device before deleting the virtqueues, as
> rpmsg_remove() does.
> 
> [...]

Reviewed-by: Francesco Valla <francesco@valla.it>

-- 
Francesco Valla <francesco@valla.it>
