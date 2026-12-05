Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507500;
	b=LFJ2fHuITYtWRp7888GMSjVWWVraHsn9JM7h2cvhEm3U1UXqIVhmpFZe2Xbr8lYGvndG
	 aFKAosjwVsoKJnZo3RsJ+Co3S6up06WOSsqx4DGcWT2Tq6E9D1XGPtYN4Epe/HoxRo6lN
	 JXEbZCUhsXNsdcMzhUtpxYArCdFEbS6DGVTLXNg3LUyhPwmgtWhVBZlY0k5kOhCVHSWmo
	 AFNZW7td5np4nnFz0Noymq8lHFzEMKYLsv11lHJl4Cic2KLuL0hjsNvdMRJKfoJqKwKeV
	 2QzaBRcBd5YSCtz0fvMDFXEvAxou71E4RYWxcQX2uLAqFt4eiiaMC0EEnxvHrzhUKbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507500;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=9u7KYIz8iQ5s1GAihBehqwnMjbc742XdpXQaIziMKkQ=;
	b=KH5ufP5KJz4qxvS8bl/wp/vkdqetdcq5w5m9jp1R4qiFGNuTDTiOWy+9ZPla+XZ9hSKA
	 VSce87xekeioA39vVelWxWo/n+CxGOR0VZyMtCchL7mGurKNNtdnf1GxCb1522nQYQHeE
	 +uCcu8nsQmU4Ega0uRgyHT22yoNYsxmz3DvqPUgdu2uZGrCqvBCs6DCCfvDg8Qy2p5owt
	 b0V0DQIhsGQViqd1XcC3ksHp6FP05TFV2DmS4o5v8nGkS1UzJA65JaryUzXhCX8ZY6lmH
	 hivK7Yu0KHkB+Sar1KgWX9yv7trQmzY+B7VcpgE1Dc0vGCQATzyTAMohZQRAFhFz1CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=huHjljoR;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D0F606A31F;
	Sat,  5 Dec 2026 21:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=huHjljoR
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jhhs40r24zKmXt;
	Sat, 05 Dec 2026 22:51:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796507496;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9u7KYIz8iQ5s1GAihBehqwnMjbc742XdpXQaIziMKkQ=;
	b=huHjljoR82oGeVJzb4q+JRcIIFQdrf6zct3KoeVdyrl4xnsvbCay9E9DjgxS7iGBGmmlKP
	DKLNDgeXkexGBep9JWdvzcFEUkeXqXLiQRYFrG3VD/97fLhCRhNpyOD4BBG0boDcsilSR9
	YtqQHYoYTJwqaH25KD6Xf86V5r0FBDb+8a68Dr0E/KoqeCef6ZRU4fNM0EiXerGTIdpaZ/
	s2KMUl80bB6UDZSuW0mXkiJ4Bj2zfm61cxseq90rjKcmP6+qW5RCjJz/e2jgn6Mj4CAPxZ
	/gdmpSVua5I+KyxSr5mVbwT+guljSfkLvie/XKhuKayXW7vGVH4z4+lgAUbtIw==
Message-ID: <08d4990b-6d58-4755-87c3-0ca68f133657@mailbox.org>
Date: Sat, 5 Dec 2026 22:36:21 +0100
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: R-Car V4H remoteproc and RPMsg support
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>,
 linux-renesas-soc@vger.kernel.org, geert+renesas@glider.be,
 linux-remoteproc@vger.kernel.org
References: <CAFQZb6JXZPg3Ku2y5bKPFfJRD+qdR7Th5sUa01+t6FB41mYRuA@mail.gmail.com>
 <CANLsYky79gbFQ0Ogf6fN_7zZjN6grgvTWXprBW_y4N8LLgofSQ@mail.gmail.com>
 <axGVGtUN8744vafx@ninjato>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <axGVGtUN8744vafx@ninjato>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: 7g7xt45encaas7rrqgwkpr5fggsfjeyf
X-MBO-RS-ID: 84ca3ce9ca8e7ce96de

On 12/3/26 5:13 PM, Wolfram Sang wrote:
> 
>>> I've recently been working on IPC between Linux and Zephyr on the
>>> R-Car V4H Sparrow Hawk board.
>>>
>>> So far, I have managed to get RPMsg communication working between the
>>> Cortex-A76 and Cortex-R52 (RT0) using MFIS, shared memory and OpenAMP.
>>> I've also run some stress tests, including virtqueue rollover and
>>> backpressure handling, with good results.
>>>
>>> Currently, I use U-Boot to start the R52 firmware and Linux to attach to it.
>>>
>>> While looking through the mainline Linux source, I noticed that
>>> rcar_rproc.c currently only supports Gen3, while the MFIS driver
>>> already supports V4H.
>>>
>>> I'm interested in extending the existing remoteproc driver to support
>>> V4H, starting with attach-mode support and reusing the MFIS mailbox
>>> driver.
>>>
>>> Before going further, I'd like to check if anyone is already working
>>> on this or has plans to support it. Also, do you think extending the
>>> existing rcar_rproc.c would be a reasonable approach?
>>>
>>
>> Extending is always better than re-inventing.  We can revisit that
>> approach in time if need be.
> 
> I asked Marek the same question at ELCE in Prague and IIRC his answer
> was that enabling cores on V4H needs to go via firmware from Linux.
> 
> Marek, do I remember this correctly?

CA cores go through PSCI. CR cores could be started in U-Boot via the 
rproc command and placed into some waiting loop, until Linux attaches to 
them, since the CR cores cannot be stopped once started. CR cores 
currently cannot be started via PSCI as far as I can tell.

-- 
Best regards,
Marek Vasut
