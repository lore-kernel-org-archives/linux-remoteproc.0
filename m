Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969554;
	b=iMc6n9McGbtKPsbn2rjDEcnvo+dC74Dk6LRfXvZVyUVs9gR7mJADQtvD2TUJSonmLDB/
	 DhQR+r/iANa6qNxfldHwHq/m310wTbm0AWHbXzVdpT4VNWRa5cOjnijn3S/KJI0fwg8BC
	 1btMq9lqI4rNGWdeTsYYu8qEX4jTfmJaINU93K5WlijyZBi1+49VzMrM7nFnr3EXoDZxl
	 TRXQP3ErLynsZd0H8qZiM8fJosbKNDQ2Xgf531iqrxxgUshNaxfD1XfSqfpOZseNfe1iS
	 07TG2LUEhGQot5ZbH96j0B7tBrSpwl2ul6ZQ3PsgZtM4x9w2tBgKNR+JUb/GUKEP8CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969554;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=VS7oCODt6Pan0EDGA2aefIfdXlWCnQ8US7gD2/KwZMg=;
	b=3X2MbdH9xOocGPvLeabSEeNJIs51fZ+0TpaI8ITFqSZyqbK+bNFMGjgv9uHsN9aUGXnC
	 thEbZTe8Vyi+v5jbB7qBthBFadkZCc8AiBBbJ+vd8jklQEP4KtgP2YXzAi5BnOrmyGy32
	 rRl03ehyDOWrsB9Y97xJmhkJD5Hi6hfP7jccTECkafeLy5ncnqW5R5tiqAomqJKUPzm6E
	 J2k7MMnde6PXrtdNs8Q0UGEJe8grKrqkAWtY9mkpherFtx7xtpodL6HkWzK5Iy5T+I1zh
	 GfK3lDInCF/YK1DdmSRBVcycX+zQkzEE4kRJXlFo7nvdTdEaEgesjAQ4EWZkqD4lwEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ITl1HwTj;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0864C606A31A;
	Tue, 22 Dec 2026 19:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0864C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ITl1HwTj
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jv5YN2541zMlfQ;
	Tue, 22 Dec 2026 20:59:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797969544;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VS7oCODt6Pan0EDGA2aefIfdXlWCnQ8US7gD2/KwZMg=;
	b=ITl1HwTjw6pK026lBglLiPkUB/66ZvXMjApO577uN78FFHo57jvHpwPGf1aQdW5JP0rUA2
	ATDsLFRZ1/vsW0GFnwUclAdfv27/bQavd/07ruKHuLgBNfGbszNqutxt4POyZLyKlxRV3/
	CHd6Cmm1tDBGK3fW+0AvZc05k+zEsZMkLOechfiYgN/LVPe5PsI+8LdqKK2seK0MgQ5uoO
	XIeQXILMK8RWWxMwnUR5uifjumZjrRs6BAyYJ2j3yrdVri5uO//TqzvW/GIuIyeLE7UKOd
	ENKJQ1BqbkBSzj9sbHCkZOB6x3Y4DLxqNklBLyKjK2qKFyCfMgvll2NYh8RfXg==
Message-ID: <04b1f2c5-0088-49d2-a443-6536d50fcc1d@mailbox.org>
Date: Tue, 22 Dec 2026 11:59:06 +0100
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
References: <CANLsYky79gbFQ0Ogf6fN_7zZjN6grgvTWXprBW_y4N8LLgofSQ@mail.gmail.com>
 <axGVGtUN8744vafx@ninjato> <08d4990b-6d58-4755-87c3-0ca68f133657@mailbox.org>
 <CAFQZb6L4=RTWsrjniYhbtEp84-XdQenTD5JaTNf-1TwZ6osYpw@mail.gmail.com>
 <1d1fcbde-37a8-4ce2-8284-2e3d2e845282@mailbox.org>
 <CAFQZb6LixZ3MLMB=opjQnsKs14q2bh3UdKXTeUw0LrByjqqoHg@mail.gmail.com>
 <ec1ab266-672d-4400-91ed-d1b0e879f7be@mailbox.org>
 <CAFQZb6KisxmLH=TdO3UDGj6R819tTOKzpEucRoC7vomUEjhDaQ@mail.gmail.com>
 <08dba4ed-2e7c-445e-b703-1c07c9e13d80@mailbox.org>
 <CAFQZb6Je8QqJqWJzMLg+tVCZ9xof9MXV5FsAv16y_82XCBQMqg@mail.gmail.com>
 <ayJq1bgU1gglT0aR@shikoro> <8d488613-e3cb-408a-9356-625d390927bd@mailbox.org>
 <CAFQZb6JDokqu3xh7BJQm0p7T+1v2kjqdxAV4Au1zpvhvNYwbVA@mail.gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <CAFQZb6JDokqu3xh7BJQm0p7T+1v2kjqdxAV4Au1zpvhvNYwbVA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 03d43648a973bf949ee
X-MBO-RS-META: 6dpkui4wn6kbed1763eue8i91nk81x56

On 12/22/26 5:23 AM, Lê Việt Đức wrote:
> Hi Wolfram, Marek,

Hello Duc Le,

> Thanks for clarifying.
> 
> I've now replaced the Bakery lock with a dedicated MFIS hardware
> spinlock (lock 63 in my tests), shared by Linux and the R52 EL2
> monitor. This worked on Sparrow Hawk.
> 
> I've prepared separate RFC series for MFIS and remoteproc. I'll send
> the MFIS series first.

This is really nice, thank you !

-- 
Best regards,
Marek Vasut
