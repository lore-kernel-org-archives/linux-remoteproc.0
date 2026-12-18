Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565665;
	b=4vUZ7u3UzBBUlX02U/EI1G89BecVZno8ZUlMVnz7UW82x7ZHKzoeqy6g8I5z9ftFifl5
	 oBnmJyfOGFq2yJKhFuhsdn40+O9skoD1ye894OFt0oTuEJ3K+nEMCaxB/SR0YTh/8VSdO
	 M6KOQPhjUJO679RAtOVF/J5CJXvamTkpey7uUSb9kVYHuce5ZiNUuSntsNjUE6kgjNGXp
	 hmf1FBIA17iExOUjB3065ha9KL+MDLhWRqf8/ngJODd0TgUR15eGW9yWhIIuZm9+Beb/t
	 CWC32ve/sowDJJqDxaYREA3vlmrE8K1/M5aSlFLVQMcgLz/9s9qyphwLW3ZrslcgvdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UiPfLfh/V7ACo3idBUkvBqpTY+fQI4LR9ksj45PN1l0=;
	b=SlEJYHAXlTP7TQti3UZetZCb8kg9PAA2bo1VgZuwewkon0I30y7MkBAGYHACgbY3bXob
	 knJYMF9DXHgdS6ahAaVlKWudeHfY78CNwKTooxWwCCDwR5lrKaESOhMxd2463N6TilsA5
	 IJZK/YrHcDpKfLOrkXcM69CijnrL3RaWAUSwapadeoh0biPi0K+Kie55qhKUCSEzKZxXq
	 RyPMW0RD+aXxStuRfcT3AtiJGJNrEhIDJxXSfqIEnvtPW3zJqAhviK7qmCi80nSJAHDWr
	 IGF23vfSpcM2NVL4g9E6+xltqIM3x2kf/Qm4GSii0RcKbc8dU9bhdkba+FulW4rySzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mV99GlzM;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB822606A32C
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 03:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB822606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mV99GlzM
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so550782a12.0
        for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 19:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797565664; x=1798170464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UiPfLfh/V7ACo3idBUkvBqpTY+fQI4LR9ksj45PN1l0=;
        b=mV99GlzMW1C7lzvGWOp9NNj81CiW3Zy3zQly44A6UMmolkWsMcDaxjfB6n+W/OMaaP
         XUfo7hOOyDOBgHbeBlIyU6ysD92pChTeUR/ReJsL/N6r/8dS4uh5CZ9hV8nr4TsbgOQz
         l9bXVh0GCLRvGCHOjS1r2vRQ2CDi0LulGu3/x2+N8msS5S2o56XuoAF3XNYi1fiNZr8q
         /yFC2h3w2N9BSk2XvpW8XBZ+4xPsb5PNUg6yfPEAmNWVGn7GN7O14hBDeVVib/vVDb12
         ZiQjb/L02o4Baz/6a4yzblDro7xvbtIH44gPqHVPfVfYezzJfnC1ThMFzwocEyRgU6sf
         9bxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565664; x=1798170464;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UiPfLfh/V7ACo3idBUkvBqpTY+fQI4LR9ksj45PN1l0=;
        b=T/eAfm81aVNfFjAT8snmpKp/YJxCsKdT2xJ3N5N5hVbuSiJVmCMADeMv1jClu+oeWU
         K2FyTAc8wIir/m5YMVOH81IDZtI6u/orxkxDSUmVO9Pjah3N/lbd9rF3k4vOOumKJkTh
         ZcVdpBmLoJgscd1LCU3EaxF1V+Z+WRXp46rPFsHgLOovNsreeYrM6zUUKFbjywbspZ9k
         PCZ4cLPxuX86VQqIhhH5x2ZWQg3vB3B/iCxVRpKh9vvd9L86mjNOjfy2m85cyhjK5ocI
         BHl9uB+8rqgrO3HGDILzoidKPdGvTHhUCa6hH+TPh7VVaohsT7aNa7ZnTAh7J3JkdCjG
         oNLQ==
X-Gm-Message-State: AB4q+uF56WLCloGcITcUnVFyFgozR0T+e/YzGEHewJNWsq5Zh9aJbKK4
	SMDo+AUhfZenMq+a7IJKq69cRF5qtiramawjH0CTUW6hj+h/sIKx8yfW
X-Gm-Gg: AZFdTZdCKRig5d+831k17G59v7E+PNA0XxeqO300UYVv7Q8GqGMJLtzeOOsFlMIE+7o
	t9QKEUPwsKfbLdPWHkV/Y/eQGBoS8JfTcjgLKz5W1n8FXLfl1ypMndI4/xWVt1EJZpacHMQnEK4
	zs2O3/ROjOpmwfvufiyjOPrDN1fxPj78axfrji9DBRB/Is5ODyTwWo8a2q/AOmzyXHsL+8yQB6K
	ZkPnmgAm0DnGhmV302WnjTIhkiEREIl+MusgKbDaqIu2S3xtW2NouDNRNMVFI8/Oq7o3N+FG/Wb
	vIIv/vtu4yloTn/wpMKCzGrO4nLAmiXcSWur56rvyMnM9utjD2zGb44PDQ19C9DDiyG0v1iN9Q4
	3+3lzszKKz33decjzfZbumJgRLBDCfYreHRsiq3B985G5oNWZC2+EBzn3Y7xw1IDWUdwQkU45KU
	k1CJldjWV7s4Gutz3jyvTzZPIFCPP3CO86DP3rN0JOjUsfgnwan6SBAmenzoZBpYibfIeGX6IOG
	sN38id66VXBsna3CE5n2mJ7WXsGBADVaef0cZ/YJzljyEuUZi+igJVx24xJlgH8Qbus1Cnlm0jr
	3hHEO4WDozHIeMH5Q+MVW7oMiLuuid6ZPCMHh2VDXzbSswYwfntX8fZUzduyu2zq6sFz2JyOx6y
	mYVRNyVff1me2ALy+UBLgYXwjXmnncg==
X-Received: by 2002:a05:6a21:e113:b0:414:1abc:6eb8 with SMTP id adf61e73a8af0-429e97a9c16mr4334241637.53.1797565663883;
        Thu, 17 Dec 2026 19:47:43 -0800 (PST)
Received: from ?IPV6:2405:201:d028:10ff:4562:5d08:cd88:4829? ([2405:201:d028:10ff:4562:5d08:cd88:4829])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm7719898a12.1.2026.12.17.19.47.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 19:47:43 -0800 (PST)
Message-ID: <fa611159-c848-4185-a729-47b57ef9eef9@gmail.com>
Date: Fri, 18 Dec 2026 09:17:38 +0530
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
Subject: Re: [PATCH 1/4] remoteproc: qcom: Fix bounds check in adsp_da_to_va()
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, andersson@kernel.org,
 mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
 quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-2-atul.akella@gmail.com>
 <b5def3bd-4028-4758-bce1-f619ff8fe922@oss.qualcomm.com>
Content-Language: en-US
From: Atul Akella <atul.akella@gmail.com>
In-Reply-To: <b5def3bd-4028-4758-bce1-f619ff8fe922@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09-12-2026 21:43, Konrad Dybcio wrote:
> On 11/6/26 7:43 PM, Atul Akella wrote:
>> offset is calculated as da - adsp->mem_reloc and stored in a
>> 32 bit signed int, while da and adsp->mem_reloc are both u64.
>> For a sufficiently small da, the 64bit difference is truncated
>> into the 32 bit int, bypassing the offset < 0 underflow check
>> with a small positive value. Additionally, offset + len >
>> adsp->mem_size can itself overflow when offset and len are both
>> large, providing a second bypass.
>>
>> da and len come from firmware's ELF program headers via
>> rproc_da_to_va(), and the result is used by the ELF loader
>> to write firmware segments, so a malformed firmware image can
>> cause writes outside the carveout.
>>
>> Rewrite the bounds check entirely in u64 arithmetic. Reject
>> underflow before computing offset (da < adsp->mem_reloc).
>> Replace the addition based overflow check with a
>> subtraction based one (len > adsp->mem_size - offset) so no
>> intermediate sum can wrap.
>>
>> Fixes: dc160e449122 ("remoteproc: qcom: Introduce Non-PAS ADSP PIL driver")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Atul Akella <atul.akella@gmail.com>
>> ---
> 
> https://lore.kernel.org/linux-arm-msm/20260921-b4-q6v5_address_truncation_fixes_upstream-v1-2-f19b4b947bba@oss.qualcomm.com/

Looks like I missed that. I'll withdraw this patch to avoid duplication.
