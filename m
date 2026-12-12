Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099014;
	b=K51mmpIov4Qa9l9J7gT2RzqAfPocFLt7KoU04Ie4sSjRPmITTlUTcHuT1ECTyKHABpnh
	 BP+JyQjXsq9aCh1nbtSaJ8znwY87PhfracLTV5AFogx8xuUT2eT64Bf1/zzVMDbf3TU0z
	 8onf4/igUI4sC2kyUOyasmjM4GxaAAS8WJ5we6BtDyajNM9MUQjop9bz6U6yqiFIxlqBv
	 kfVn5FhcGnagKkir9IUkpXV6+Npwhmv34PcGt5awdla5oUHWeXurHcTkjZzppqqoUoHvx
	 F0hebkUFzgW5LtwUEEyD9XbCZb4euJJItzGNazvkb9JwohbmKYM8JEC8lUn5fMAMh0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099014;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=a1iV/cDcbNu3tCYDVhsskWFKv3m4jiCQIjIUfoFdGTQ=;
	b=F92L+tu7CxuNOVMnF5u7j2UIyFnkRusfMw5EQWeLEmpiZXsSZXKF0Cklcm339uuwswRT
	 LEzI6i+oBGGUp1BHT4WBiiHx0dsOyLrROqe6PA2bUhniH+Fnq8qU5HidNCOTMfabsDQrq
	 eWWjpPj9vHJx/SPtEGsyBLuVR85qnYorKynZT7BM2hVsxAuZw3FBw9eCRHq3Mu6Jef1I5
	 btjC62ne/tEDIPAlU1ypCtruyBbi7AEd8a1KGv3fisIBw1ykj2mlkW4hJViiPkwwC5qo/
	 y0gNeGRB6TEQ3Bt0SJn+MGIRvnvZM23V80hY6huBrOvEuY0We1Vt0MhjfNFOiBR60zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=DGWdxrdo;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF74606A325;
	Sat, 12 Dec 2026 18:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF74606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=DGWdxrdo
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jmvcK6Gj6zMlsK;
	Sat, 12 Dec 2026 19:10:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797099009;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=a1iV/cDcbNu3tCYDVhsskWFKv3m4jiCQIjIUfoFdGTQ=;
	b=DGWdxrdoA/nF2AZI9JB8Vctppfagc87Nym7EWwo6GJ8S4VgOAYnTBbVdLjFgBmKd2IgP84
	mxutmb9n2r/hEqqMEJM84aoZP59q70tgE5jy5j9chRyyv/QGv6+MCeSMXA3kQU94dIHVz2
	/aDAU+2G495bAFh2ea+Enhk++Wttf1QhlunQwDYxQTJyJxHAxYrG5pchbcN5Igkur4HZjG
	TUYGMv05+alhwDX6unAdGqKoh86zHSDyZbLgcOPtI5Rj591Lm9hGmJdUNHxvMmjrIBja2t
	SEp4hqMfOUonTVbG9qwlhEmHjh6A8AxSN2NI/2jRIVesKwdhNKi1A9CGFDZ8Mg==
Message-ID: <ec1ab266-672d-4400-91ed-d1b0e879f7be@mailbox.org>
Date: Sat, 12 Dec 2026 18:50:35 +0100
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
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <CAFQZb6LixZ3MLMB=opjQnsKs14q2bh3UdKXTeUw0LrByjqqoHg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: atfw1ooi9m65cfzqw89ubwruanba7cj4
X-MBO-RS-ID: 869e855d6fcee927ab8

On 12/10/26 9:43 AM, Lê Việt Đức wrote:

Hello Duc Le,

> Thanks for confirming.
> 
> The mechanism relies on a small resident monitor running at EL2 on the
> CR52, rather than stopping or resetting the core at the hardware
> level.
> 
> The sequence in my current prototype is as follows:
> 
> 1. Linux sends a cooperative stop request to the running Zephyr firmware.
> 
> 2. Zephyr quiesces its RPMsg/MFIS communication, performs the
> necessary cache maintenance, and enters the EL2 monitor through an HVC
> instruction.
> 
> 3. The monitor acknowledges that the application has been parked and
> waits for a new start request from Linux.
> 
> 4. Once Linux has confirmed that the application is parked, it can
> replace the Zephyr ELF image in the reserved firmware memory.
> 
> 5. Linux requests the monitor to start the new firmware from its entry point.
> 
> 6. The EL2 monitor remains resident throughout this process, and the
> CR52 core itself is never stopped or reset.
> 
> I have tested this mechanism on Sparrow Hawk, including 100 firmware
> replacement cycles per CR52 core (CR52_0, CR52_1 and CR52_2), with
> RPMsg communication re-established after each replacement.
> 
> One limitation is that this mechanism requires cooperation from the
> running firmware. If the firmware hangs and cannot enter the monitor,
> Linux cannot force it into the parked state.
> 
> This has been tested using a separate prototype on the BSP kernel,
> rather than the mainline remoteproc driver.
> 
> I'd be interested to hear your thoughts on this approach.
This sounds nice, I have but one question. Would it be possible for the 
EL2 hypervisor to directly handle the request from Linux instead, so 
zephyr is not involved ? In case zephyr crashed, the EL2 hypervisor 
could still tear zephyr down in case it received such a request from 
Linux. What do you think ?

-- 
Best regards,
Marek Vasut
