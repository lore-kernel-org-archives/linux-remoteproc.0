Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327204;
	b=CaihGBOpzJO7wIW2P3rf5fmjYe+rbggo6PtNFWzUyBgWTNdWg36VTq9I77RmBUW+3q4G
	 BwxnJUz1rZh4pT3s8ieeNbiO+GIVdnALh1LgkW3f7byJfOt7qL4rDS/77l3f+tH9p7ZQh
	 LOds7kZ2clk4rxrYuf30nZ8OqW96jekIUr9kZ5hvj4Wl7aRUJChvWsKohemkTPz/Dev9B
	 BTdoSCEI/fVvHTDO39nh1bIVc5vA+88ye4jev2Lw0x/G8rtxjMw2iQoTxR94nEJaJMAEH
	 AUKTc6YbkcNL9jEXaCyGKf3UMjZ6Rl5lt38/7biGdf85p/y3IV+zOK34M25sKZiTDiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327204;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aEPnSQX/Lc19rodg+f/dWahZWZrVl8CUlbajdNREJCs=;
	b=dgHRZBCabyhTK2BF6XbkcJpNKj47StNmU5KpkNB7Nz+u4uH36F21UYDgHIsS//l8bYbY
	 e861OjD/7LbdtyEgR7ilz85zwYYpElhom2P4A4a1ZMFoYHla0TKJ66R2KkxUyNaS7Ch+v
	 +UajamQgAPaaYDnQWmcBQVn0RgcWH7qGB9TTOSIkItoq0vHzI/jC282rVbehtpJ1DNq//
	 eOKPRFWDTJDglKxn33H4VLyNzzHHx8UPpnRilMmsjsENIWRCMf1zDeV+fTuxZOp+TFity
	 t4HnmEUk+r70uD0FloWwUj1OuamsZfm/Gfgq0oHBpyZekivSQ03zjGfa7kSTImvEPVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=2oPOhpRJ;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5354606A33C;
	Thu,  3 Dec 2026 19:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5354606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=2oPOhpRJ
Received: from [IPV6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd] (unknown [IPv6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id CD8135340103;
	Thu, 03 Dec 2026 20:46:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1796327195;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=aEPnSQX/Lc19rodg+f/dWahZWZrVl8CUlbajdNREJCs=;
	b=2oPOhpRJnvnhi3UdfRh4+tKP7ptQZeE7CUAMIp5rxj8PMLRAvmKySnXekXXZPoBz1PKOVz
	Gom2FK12N/sAgsBYQ4Is0df6djcapOInTBtmDhX/YzX6HMOVt8bPyorkuqI6qqA0tYqDDj
	ymkqA9OmVB3U8My6vfdW8ERAqpDLwLE=
Message-ID: <575c5d2a-66ed-4b00-97c8-a1dca4310be8@ixit.cz>
Date: Thu, 3 Dec 2026 20:46:35 +0100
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
Subject: Re: [PATCH v3 2/3] remoteproc: qcom_q6v5_mss: Publish socinfo for
 Pixel modems
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
 linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261116-modemsmem-v3-0-24ebc7ed6eb9@ixit.cz>
 <20261116-modemsmem-v3-2-24ebc7ed6eb9@ixit.cz>
 <a25c4165-30a7-4d47-b366-de34515eacef@oss.qualcomm.com>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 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
In-Reply-To: <a25c4165-30a7-4d47-b366-de34515eacef@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 14:16, Konrad Dybcio wrote:
> On 11/16/26 4:50 PM, David Heidelberg via B4 Relay wrote:
>> From: David Heidelberg <david@ixit.cz>
>>
>> The modem firmware on Google Pixel boards (Pixel 3 through Pixel 5a)
>> reads the SoC platform type, subtype and revision from the first
>> vendor-reserved SMEM item (item 134) when it boots, and refuses to
>> come up unless the application processor has filled it in.
> 
> [...]
> 
> 
>> +static int q6v5_socinfo_publish(struct q6v5 *qproc)
>> +{
>> +	struct modem_smem_info *info;
>> +	struct socinfo *socinfo;
>> +	u32 plat_ver;
>> +	int ret;
>> +
>> +	socinfo = qcom_smem_get(QCOM_SMEM_HOST_ANY, SMEM_HW_SW_BUILD_ID, NULL);
>> +	if (IS_ERR(socinfo))
>> +		return dev_err_probe(qproc->dev, PTR_ERR(socinfo),
>> +				     "could not get socinfo\n");
> 
> Sashiko explains why dev_err_probe is a bad choice here

sure, fair, I considered it kinda irrelevant here, but technically it's not 
probe and -517 is not a thing here.

> 
>> +
>> +	/* hw_plat_subtype was added in socinfo format 0.6 */
>> +	if (le32_to_cpu(socinfo->fmt) < SOCINFO_VERSION(0, 6))
>> +		return dev_err_probe(qproc->dev, -EOPNOTSUPP,
>> +				     "socinfo format too old\n");
>> +
>> +	/* -EEXIST: the item survived an earlier boot */
>> +	ret = qcom_smem_alloc(QCOM_SMEM_HOST_ANY, SMEM_ID_VENDOR0, sizeof(*info));
>> +	if (ret && ret != -EEXIST)
>> +		return dev_err_probe(qproc->dev, ret,
>> +				     "could not allocate modem smem\n");
>> +
>> +	info = qcom_smem_get(QCOM_SMEM_HOST_ANY, SMEM_ID_VENDOR0, NULL);
>> +	if (IS_ERR(info))
>> +		return dev_err_probe(qproc->dev, PTR_ERR(info),
>> +				     "could not get modem smem\n");
> 
> We really need a size-check here.

ok, I'll add in next rev


> 
>> +
>> +	plat_ver = le32_to_cpu(socinfo->plat_ver);
>> +
>> +	/* modem_flag, efs_magic and ftm_magic are left zero */
>> +	*info = (struct modem_smem_info) {
>> +		.version   = cpu_to_le32(MODEM_SMEM_VERSION),
>> +		.major_id  = cpu_to_le32(PLAT_VER_TO_MAJOR_ID(plat_ver)),
>> +		.minor_id  = cpu_to_le32(PLAT_VER_TO_MINOR_ID(plat_ver)),
>> +		.subtype   = socinfo->hw_plat_subtype,
>> +		.platform  = socinfo->hw_plat,
>> +	};
> 
> Aligning the assignment operators is 'eeh'


I'll change it, but... it's so pointless IMHO when we trying to ship something 
which works. There is 100 000 critical/high severity issues around the code, but 
few extra whitespaces?

/me screams in extra spaces

David

> 
> Konrad

