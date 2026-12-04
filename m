Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357331;
	b=elvjEg85ZLKwKnc8AzSaRwTWaTdrAXL0as/lPLjD6jqDRAyaWNeKE+2F5781bcFX/6EU
	 9obGr2zXzP1gDgSrhv2ymkO+1RcIaqkLQ4mZWjod2JH5tcXJEOEWG7oSkCrk6Tx/YyAek
	 qLeJoHDzCRX3JIQRV5zGQWOHw0MLip0XQMosV23SRUdwWVNDCBZmpXpgJYfmjudS4cswW
	 zhX+4z9P2/cYgjE8JFgTUZFVRgD4gf1LPLTMzfIzsMjOHBbeBAuhlahgpb2iEaw0QUeH8
	 xYU0nEK8JwbHTejLO0aD8fbBwalt3nePRu4ScYhAlo+41keiBHiDuWOQlhxdPpKlg1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357331;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=BTwcKHsXbDWvyjkwL72v47CInguicPks0Lec3OWBs1E=;
	b=fDPNMBgOtiTS9tFMBgajoAxVIY6y1IIXNTq3JGpy//Yk7ARY42vwQN2V+0FNjA0v6jVE
	 bd7wjb+hTyZKnA3LBLj2TW1unhunBBre1+m94tD48/ZDDFs/poAll+zAa2wHPtqSvvGVj
	 xiVkbyE/uUy6xSwU2j+LRp/mIHPoU9RAut3mmNeOYW2WKRPS/Hu70hbWoFbBfYTi7OOPD
	 c/ZBrePe3CyzVRWnQo4MrJ++rPmm2grmIOxVngSK2JFiZCRV7Uf8nxTD3lJG/tXXq7LBB
	 h/6Zm4UyIGyUre/4mfsIOgeuNP0yyukMrup4nWlFbkI5zm9t7GFU8+F4pcjhLpN9W0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrispinetinega.com;
	spf=pass smtp.mailfrom=chrispinetinega.com;
	dkim=pass header.d=chrispinetinega.com header.i=@chrispinetinega.com header.a=rsa-sha256 header.s=default header.b=mmSvZ56b;
	arc=none smtp.remote-ip=104.207.68.34
Received: from out-93wp-a34.jellyfish.systems (out-93wp-a34.jellyfish.systems [104.207.68.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA93F606A32D
	for <linux-remoteproc@vger.kernel.org>; Fri,  4 Dec 2026 04:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA93F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chrispinetinega.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrispinetinega.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chrispinetinega.com header.i=@chrispinetinega.com header.a=rsa-sha256 header.s=default header.b=mmSvZ56b
Received: from mail.privateemail.com (unknown [62.8.90.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.privateemail.com (Postfix) with ESMTPSA id 4jgdJn2QJKzyNc;
	Fri, 04 Dec 2026 04:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chrispinetinega.com;
	s=default; t=1796357307;
	bh=BTwcKHsXbDWvyjkwL72v47CInguicPks0Lec3OWBs1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mmSvZ56bx1eH1JBqkgBN5TNzSUjK/uFh4cafeUn3JQHHWNREjMhi1ZRcyozMt0Iap
	 MoVeFJTRMgMmBSGsstMpeIHN3BdRnpvh8fc1xzN67WvC6nqQ0xzZnyCIRW47LMqrpv
	 D2Dt/30DBJTJEsAVEmFbPxafE3XXFQU0mPWodMzXjdmxouVinh06y2OG78NWRf/wv8
	 VpP4s7QlRSQrHLqka0PkXkaSleSirPa9LOmmxcOSZS/JaZmbfSScBlb5dDWMcJBCGv
	 Me/+F6P7GmUxrCQsrRMpPiyA80eQ3uJrzAPTQkkphiF2uAtkSc79Qh0R16/0JHWIux
	 p20aYFQgzLWeg==
From: Chrispine Tinega <dev@chrispinetinega.com>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chrispine Tinega <dev@chrispinetinega.com>
Subject: Re: [PATCH v2] rpmsg: char: Drop messages that arrive while the device is closed
Date: Fri,  4 Dec 2026 07:04:11 +0300
Message-ID: <20261204040411.2238449-1-dev@chrispinetinega.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axGl4BY14sMMPzqY@p14s>
References: <20261123191453.1172967-1-dev@chrispinetinega.com> <axGl4BY14sMMPzqY@p14s>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: dev@chrispinetinega.com

Hi Mathieu,

On Thu, Dec 03, 2026 at 11:24:48AM -0600, Mathieu Poirier wrote:
> > +	if (eptdev->default_ept && !eptdev->ept) {
>
> Is there a point in checking @eptdev->default at all?  From what I understand,
> checking @eptdev->ept should be sufficient.
>
> Otherwise I'm good with your patch.

For a non-default endpoint, rpmsg_eptdev_open() calls rpmsg_create_ept()
and only assigns eptdev->ept after it returns. A transport can invoke
rpmsg_ept_cb() inside that window while eptdev->ept is still NULL.

For example, qcom_smd_create_ept() -> qcom_smd_channel_open() installs
the callback and moves the channel to SMD_CHANNEL_OPENED before sleeping
for the remote state. If the remote side opens and sends an initial
message, qcom_smd_channel_intr() runs rpmsg_ept_cb() in IRQ context
before rpmsg_eptdev_open() wakes up to set eptdev->ept.
virtio_rpmsg_create_ept() also registers the endpoint in vrp->endpoints
before returning.

Checking !eptdev->ept unconditionally would drop those initial messages
on a newly opened non-default endpoint. On release, non-default
endpoints are already torn down by rpmsg_destroy_ept(), so only
eptdev->default_ept needs this guard.

Let me know if you want a brief comment noting that in rpmsg_ept_cb() in
a v3, or if v2 is fine as is.

Regards,
Chrispine
