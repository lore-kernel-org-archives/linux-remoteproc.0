Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426924;
	b=vjO3q55M7A9ZJ3dnJIDU40TlN2lzPUphI9q4ZVt9ttyepgMiPQEhR0KA1GU5vpMHRoTs
	 v5uYEkLvgd0OFznD7SQaibF0Vqexw9Y0cS6AVz1hHhWYfCAcJgzdTMf6HjYOKUR1Gfsdo
	 h5k9E8iJrzOqrRAz8Vw04a6cfgRKkPY9/4muPWMupNiNGfocq7bt6tTchYbNgI3P6VVew
	 eI4Djx4oYIw/LooAlJmDmr373PGSfWRgpaU2Ows3i8qUBh0Cdeq5jn7Es4JaGacvrecOm
	 K47HyJ/yxElze/T+af8lHQcmsEAJY1vHVDTK6gC8qxUU40uTcJdjFnR51XjRJGLJjaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426924;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=XmNdOIBEKRmC/sysE0pmBrqMUBqL8JOFqAv95GzcR30=;
	b=ScV7wuvlgXwhx3Pq+Cecc42sWPiZl+88VdrQrndkCFD87kCBK7w6YCV71OnHl2EQW4kw
	 DXhEL6j4cGjQyfqcmwgl7PapB+LtFCWQQdrlb81PoSyMNiWoaLTtWfeduujrs6xTXIeOv
	 fIslNDGUE08irXT7yBJ8FRadQpzykiijrd4QgsMltQ45qGBDUugnXI8WKGTwBzK/qKgIL
	 /CUdDhvHSL9kmfPffbY6PlG8qP63Hs07iIke6Qtc4CTz0ACLrtYeFcPn3qk++EEIA1PMv
	 8LthugvoWVBCbnGsLFYXXeUwKUoZB1fwz4HDwHMt8GCnxg6PN3jcXmAFvheYvYTXQWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="CBMQdp/u";
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CA0606A321;
	Wed, 16 Dec 2026 13:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63CA0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=CBMQdp/u
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jqDtC0pZczKsXx;
	Wed, 16 Dec 2026 14:15:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797426915;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XmNdOIBEKRmC/sysE0pmBrqMUBqL8JOFqAv95GzcR30=;
	b=CBMQdp/uOnYVICkdjODG1+9gYyEYdnadhgMB6YtfycM6HUixRNv1FM2inSNbwpDW4vYc+p
	bhJBCiIenXlqgTKgsi9yu/Sh7fLA2UYT2jAbVEJZekHhBfxNsu3IJQZNWkHXkEnM8kiBXn
	mgJo+DWgIpmMDT4yfrxxp6wAekVw/BrAa9CNkkML5gIwc6mqZ5sx497lEczoMEu5gGaj9y
	vOn5z5BWMHYkuOcPk7FPsGbS0z6ulTcEJdvX2/0J/7aNaqsh/67Dzs7FXGL3hOxLmRbgXa
	PC9JCtdZohXPrrnFRkqI383/gohCToK86q1Hd0KnJoaMJw554DLRnymjIkzWkg==
Message-ID: <8d488613-e3cb-408a-9356-625d390927bd@mailbox.org>
Date: Wed, 16 Dec 2026 12:59:26 +0100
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
 =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Cc: Mathieu Poirier <mathieu.poirier@linaro.org>,
 linux-renesas-soc@vger.kernel.org, geert+renesas@glider.be,
 linux-remoteproc@vger.kernel.org
References: <CANLsYky79gbFQ0Ogf6fN_7zZjN6grgvTWXprBW_y4N8LLgofSQ@mail.gmail.com>
 <axGVGtUN8744vafx@ninjato> <08d4990b-6d58-4755-87c3-0ca68f133657@mailbox.org>
 <CAFQZb6L4=RTWsrjniYhbtEp84-XdQenTD5JaTNf-1TwZ6osYpw@mail.gmail.com>
 <1d1fcbde-37a8-4ce2-8284-2e3d2e845282@mailbox.org>
 <CAFQZb6LixZ3MLMB=opjQnsKs14q2bh3UdKXTeUw0LrByjqqoHg@mail.gmail.com>
 <ec1ab266-672d-4400-91ed-d1b0e879f7be@mailbox.org>
 <CAFQZb6KisxmLH=TdO3UDGj6R819tTOKzpEucRoC7vomUEjhDaQ@mail.gmail.com>
 <08dba4ed-2e7c-445e-b703-1c07c9e13d80@mailbox.org>
 <CAFQZb6Je8QqJqWJzMLg+tVCZ9xof9MXV5FsAv16y_82XCBQMqg@mail.gmail.com>
 <ayJq1bgU1gglT0aR@shikoro>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <ayJq1bgU1gglT0aR@shikoro>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: 75b39a31cfi88g1y1ttq8j99rfi74khy
X-MBO-RS-ID: f5b3eafecbbeab4187e

On 12/16/26 11:41 AM, Wolfram Sang wrote:

Hello everyone,

>> Regarding MFIS, the issue is that Linux and the CR cores share the
>> same write-protection mechanism. A protected register write requires
>> an authorization write followed by the actual register write.
> 
> Yes, this is sadly cumbersome. Later MFIS revisions seem to be better.
> 
>> I'm using the Bakery lock to serialize this sequence across
>> processors, including the readback before releasing the lock. On the
>> CR side, the lock is managed by EL2 rather than Zephyr.
> 
> "the Bakery lock"? Is that one you implemented or is there a hardware
> based one?
> 
>> This works in my tests, but I'm not sure how to establish which
>> firmware components may use the shared write-protection mechanism.
>>
>> Wolfram, do you have any thoughts on this?
> 
> My idea was to define a contract between all components that one HW
> spinlock is used to serialize the write-protection mechanism. Getting a
> HW lock requires only a read, so I thought this should work. For U-Boot
> and Linux, the special lock should be described in DT. For earlier
> components, well, you just pray they keep the contract :/

Note that on V4H Sparrow Hawk, U-Boot SPL and U-Boot are the first 
components, so that is a non-issue.

> I never had the time to implement something in this direction, though.
> So, I am very excited to see you working on this!
> 


-- 
Best regards,
Marek Vasut
