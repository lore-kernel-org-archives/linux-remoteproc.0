Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396546;
	b=xhxi5XpX+H5OPwdnC8OaHOMsevgQIYQyes1vRBVUEZEGVLr45CXqP6kgshFXW3h2JPRn
	 TMVxW/9A8lqdrTIS0RQd/VeKAiMk9WxWjNS95J9Yt+mzMlAl22S8HkosALJtPN0Vk/53g
	 x8NIUFKku9DiHOw6wMqxzPrVEiet22ck7UqVnCwfy3GO9WfI+SFwcZZ3AKpWn+5X1q2w8
	 zhVNDnKop+JpdYBym55FkVtLj3sY0RjYIgtyxLM7frZdEaXYYh91sXH+2HUj8EbcFNBsg
	 zyOTLzkw8TTUBMKMgqP2jnYGUVrlIVhV6Qxuj9AOY22y07AMM7q6bNKsn2g9C4oXwmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396546;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=S68bDlUPMqYuxTkim/BR/tjcJU/8IcuyaIYKQucfQ2Y=;
	b=WdJyl6/DxpRNetsiK1rG2gE7c/i8kzduRmbQ9CQuisymDxEOTwzRCJdRASsIaKciLzeb
	 Sf6mJSopZpaZPixDoIzjVfvdj+Bs+Wiml1ysp3f1fdblGIbF1btJvYZarHQhREZmyw2x3
	 qqZDr7RYnXZfqJl4/wGm4+JBHX+aYlkiJb5tcEt1S5PJ5bmDizeiyShqzclOftsZiAmdq
	 8nmI8fVJsFR/ihhdK/WTu+g5iEWp3CuTwmIzr+eT5l9pJnYegLgWaVsOSyfqKIiGiSGw9
	 +Mw9vU8EWTOYyCzIF4YmoZcfLBrUEstgWn3EL336zj0Vito6+S79MG3IlOhtkqR5bjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=REn8AVCX;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A8C606A329;
	Wed, 16 Dec 2026 04:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A8C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=REn8AVCX
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jq1f048vCzKmcP;
	Wed, 16 Dec 2026 05:48:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797396536;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S68bDlUPMqYuxTkim/BR/tjcJU/8IcuyaIYKQucfQ2Y=;
	b=REn8AVCXRsHXOPdffngjO4AEIZ6LsDv0auaqxe7Fxw2Q+XzYxdh38mVMm2wenAjmB3gl0H
	8FOzpmb1SMerQrBerMvh7POofqw2GmjztR+z0KmiMNgSaA1ghaga9TCnbTHXmDCIy/oCFr
	CAvDNiG0TWoq44VIHXzd676AKEG5jGssp+znTXtH5u/0BIvPZq+zYesjQYURYClpvgqyyP
	m/QixKucFpnwEwLrcd+bbeGyrR5zy11rCUvrIPronP6s4J3T2Ct5peAz8UUCcyUUyAkbsK
	KtQrskFyATyg1NzDjfAdvwByBtqYjm+9IsX4pvDA8d3zuQH1vuSyGzkcAEw6kQ==
Message-ID: <08dba4ed-2e7c-445e-b703-1c07c9e13d80@mailbox.org>
Date: Tue, 15 Dec 2026 16:45:14 +0100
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
To: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 linux-renesas-soc@vger.kernel.org, geert+renesas@glider.be,
 linux-remoteproc@vger.kernel.org
References: <CAFQZb6JXZPg3Ku2y5bKPFfJRD+qdR7Th5sUa01+t6FB41mYRuA@mail.gmail.com>
 <CANLsYky79gbFQ0Ogf6fN_7zZjN6grgvTWXprBW_y4N8LLgofSQ@mail.gmail.com>
 <axGVGtUN8744vafx@ninjato> <08d4990b-6d58-4755-87c3-0ca68f133657@mailbox.org>
 <CAFQZb6L4=RTWsrjniYhbtEp84-XdQenTD5JaTNf-1TwZ6osYpw@mail.gmail.com>
 <1d1fcbde-37a8-4ce2-8284-2e3d2e845282@mailbox.org>
 <CAFQZb6LixZ3MLMB=opjQnsKs14q2bh3UdKXTeUw0LrByjqqoHg@mail.gmail.com>
 <ec1ab266-672d-4400-91ed-d1b0e879f7be@mailbox.org>
 <CAFQZb6KisxmLH=TdO3UDGj6R819tTOKzpEucRoC7vomUEjhDaQ@mail.gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <CAFQZb6KisxmLH=TdO3UDGj6R819tTOKzpEucRoC7vomUEjhDaQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 1d6e9a769b796b3531c
X-MBO-RS-META: pguiij6s8s1kp7wqj7jo65a9rgiqpr7m

On 12/14/26 10:36 AM, Lê Việt Đức wrote:

Hello Duc Le,

> Thanks for the suggestion!
> 
> I tried this approach on Sparrow Hawk and it works. The EL2 monitor
> uses its own physical timer interrupt to handle requests from Linux
> independently of Zephyr.
> 
> I tested this with Zephyr hanging with interrupts disabled and with a
> kernel panic. In both cases, Linux was able to park and restart Zephyr
> through EL2 and restore RPMsg communication without resetting the CR
> core.

Nice !

> What I'm still struggling with is the ownership of DDR and MFIS.
> 
> For DDR, I'm considering static memory allocation through
> reserved-memory in DT, with the corresponding reservations respected
> by the platform firmware.

Would it be possible to use the "resource table" for this purpose ?

https://www.kernel.org/doc/html/latest/staging/remoteproc.html#binary-firmware-structure

"
In addition to the standard ELF segments, most remote processors would 
also include a special section which we call “the resource table”.

The resource table contains system resources that the remote processor 
requires before it should be powered on, such as allocation of 
physically contiguous memory, or iommu mapping of certain on-chip 
peripherals. Remotecore will only power up the device after all the 
resource table’s requirement are met.

...
"

> For MFIS, I'm using a shared-memory Bakery lock between Linux and the
> R52 EL2 monitors to serialize protected register writes. This works in
> my tests, but it assumes that all users of the common write-protection
> mechanism participate in the same locking protocol or are otherwise
> excluded.

I am not quite sure I understand this scheme fully, so I cannot comment 
on this. Wolfram ?

> Do you think this is a reasonable approach for V4H, or would you
> suggest handling resource ownership differently?

For the DDR there might be the possibility to use the resource table, 
but static allocation might be just fine too. For the MFIS, I cannot 
tell, sorry.

[...]

-- 
Best regards,
Marek Vasut
