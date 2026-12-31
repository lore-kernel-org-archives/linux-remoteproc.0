Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728820;
	b=PAdSmnlA4AoIigiUM4IOAtlIRyKlk6ICKFlyGnItwBMbvVTJw+Tq1hy8EQfC8HDXehwY
	 iGrfNRxc3luhayNVbp2JHwAcJfitnnDMSykROdbRk9iGTsYGFdSSbFb9ba2yL/lDcniuy
	 ByUff3W+qw4rU6kQ8JmaRugTj/Y9J5GGFajA6y7Iy5BW3ssGNzWhqYBjHh/FslA5pDg3G
	 O+ziBHE3ybSLjofVyES8PqQxY/Y6qZ7nCq4UCLoWu2UbFpnu2GSkt4psR2Dadfv1G94ed
	 a6Gf8waxjgb6JTsfreBlQPr21P81soDeBtlIPUo2RjeGxd8PbvNBtVBuzE+v2bGupPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728820;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=UpMuFDeEbE4qqAGdjchMGkD/JWnryCdwOrhLvZVo13A=;
	b=rs32VHEtUrQ9oBr094JS14ChUd4e2BK20PKp5BZ2oc+R6ew8wo+dWcuLhMBcHyH9igIJ
	 HLw0xpHOkmvjrsvmqjUOLrvH0aGfIRG93dvhjzQ0268JY2xwW0IVIoMfwFQY0YH/18YBr
	 0T1O+QsOqRYsLDFF0qmgk/971UM7MlTXnEZXup5ODeQywuw2iyJmn/nlcPWeR+JUSADUw
	 eFqWdAkae7QjzON4V1crt0U9eUIMySRjJIP0I/ChAPm3xVWlgDAxc4KqzhEJ2dvsMxfJ7
	 gsyM8WEnab0vQ7CoJVmXyfDc43OGpiV1uQm8AISTciNBGjiq9iV1X2lTHP5Bm8cnFLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="Zwr6hom/";
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C68B1606A31F;
	Thu, 31 Dec 2026 14:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C68B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Zwr6hom/
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4k0VLf0GGCz8vKT;
	Thu, 31 Dec 2026 15:53:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798728810;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UpMuFDeEbE4qqAGdjchMGkD/JWnryCdwOrhLvZVo13A=;
	b=Zwr6hom//6BO4WJ7eGZBzq90B5YMlqpY9C4V7qYveBznD9GLGopogr9tnG1slyRLM4TLfl
	orLjGNRD6BjwU0/pt8lDLrvGpedvKRkUFAqxOX2XKh3CGRXj397wODCJrkd5b+mE10QjYX
	8D4RFLpqxE8rL4LaeQ1Jjgpka0ZKoNlisBQGqH9Q1+ptHViotZeKEc6KFOKUG9z9tyuyHo
	Ns/VICm6Fyd8soADguK5f0sQ/dr4IY8EqcvR7NgoVcTJkUzAfWMi2C3n3bZkXvoLswbttq
	kyiN8TCFXo1C7aGj8EC4J5JaCth+rA3w5RN3wq/IiiAhALeKQiIrSFukDD56bg==
Message-ID: <6d5966c7-80a3-4116-9732-d935a373a8d5@mailbox.org>
Date: Thu, 31 Dec 2026 12:51:25 +0100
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
To: Duc Viet Le <levietduc0712@gmail.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
 "geert+renesas@glider.be" <geert+renesas@glider.be>,
 "linux-remoteproc@vger.kernel.org" <linux-remoteproc@vger.kernel.org>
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
 <04b1f2c5-0088-49d2-a443-6536d50fcc1d@mailbox.org>
 <KL1PR0401MB43392D95981F33E75E6CB79DF12FA@KL1PR0401MB4339.apcprd04.prod.outlook.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <KL1PR0401MB43392D95981F33E75E6CB79DF12FA@KL1PR0401MB4339.apcprd04.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: fezb7jg7uyjmk6e4d57o5foz56yk8san
X-MBO-RS-ID: bd008477c2de276ff25

On 12/31/26 9:54 AM, Duc Viet Le wrote:
> Hi all,

Hello Duc Le,

> I've posted the RFC for MFIS write protection as a separate series:
> https://lore.kernel.org/all/20261231084155.39401-1-levietduc0712@gmail.com/
> Thanks for the feedback, and happy New Year!

Thank you and Happy New Year to you too, I hope it is a successful one !

-- 
Best regards,
Marek Vasut
