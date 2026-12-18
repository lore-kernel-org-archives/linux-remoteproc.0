Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565766;
	b=G668dLeT+ga309Gv0oDGMTAeeF9lAtLBst0AJb4X0KHaqOl7kL3WjaoDl2W2Dswtq5Ot
	 jRt8PWl6u+JBbTq+X8DNCSpIj8w3y8jaR6ExeNEIRIOizrgGroTwpmvGKaXQkfheFkgoI
	 yEJERyTdrvHR1ysAI/ZTmHhykDpAjAn1x8856IjT2ylg5lI01l5fCqtNiCgi6QOiw49qM
	 DTzs9LqvyncaFECBE4gO5JZqWEo3TUf1pSCBhITsc+DQr8YWD3ntzIwryDLRLi8kuSXA7
	 vRjgxcUd9X8gFIIql+gcKaEAX9gX/O2Ls+3TFAu0wmbdNoMawmfKE4Y0S7w2LX3yYmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=IzRrhCV+dliAvIfEyLMucr+B7Ju6aPjML8dPC30oAHo=;
	b=QcndI/kFgB4+VwomhWuzD3Zlr8tKhSyVixVEMLgzMFOgql1qkLy0e8rlRMxddp5zCROl
	 nRTl59ohfjP7SniU0ogESIbsVQVXrdIt42YnNjO3Ap9SKrYHETBLp3/4h6VKr7dF4a5fr
	 eKDTkTKFVjSOU6/tvS71RM3+XdV9azRK8F8Lr+WaKvqZvHQm70VE9/TyzrjNpncYAOH2Q
	 LcfPhq03VC0lggNJEQij91GVDL2cm/TU6edCYKSbbyY+cagEfu0WAZvkintAb2IyEK623
	 0X3ya/jG2YuYno4oBs5MoYVB0blT+tPBHH/a7mvhwggQMmI/czOaXII5ahey1lrjvAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DuzrmLS7;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B880606A31D
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 03:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B880606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DuzrmLS7
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so948595a91.0
        for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 19:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797565766; x=1798170566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IzRrhCV+dliAvIfEyLMucr+B7Ju6aPjML8dPC30oAHo=;
        b=DuzrmLS7C3BoJjvIvDE0zHKdCZ42oEIqnsUVnlPbzVeiFQvE3MUYIiBicGfqAsw4yI
         jBkxaIX/rjnFlF9sqteaJocWELG6XqE671vCXP9qgafu8Ht47fvAoeMSJ4DOPU4lcnrX
         dm6WSEjnfp6uErJ1A/ySGY0ftj6utRSVk2TX+vU61hCgjqDDRbS8I8fbzySm0Cxs0OZy
         goP2MkzjDikxnyd4IIxWN/fPiGgX416ooKRXH7wvKKKvHoL832ANVWkYuVs+KyxMC7gm
         PxNvefPW4l+3EFEpRd2WIdWBAk1A1Wb8zl38dTpObqH75BXq/sYAqQSrGRvaYbdl52mZ
         LZiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565766; x=1798170566;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IzRrhCV+dliAvIfEyLMucr+B7Ju6aPjML8dPC30oAHo=;
        b=Yl5LIzmRjdoKUWCc5P4JBEFJ84oJv89ngm/8QNDeSRtjVzHs0D6X8jdNoHpJRNyeuU
         G5J7hZxAV9dSR7RIS9G/aHPKtCWYb7Yaojm9MIfWcT26ewTO1IIl+Vz1mmP8xoMOCHfa
         L14I3Kd10w6UkGYBovYhWWP9umvCpY22vXe5VdJvrz/QQn1b9gZDNlftcUktbyv5VO3D
         RBFJV6uKXUuKU2V3p1KksZ3oZsbJqzlNQmYH/1nGlxzviFlapcOcZd6F+GlPHofSw2DZ
         dnxjvMl5m6K+90/H7S8jvk/lJb50RKY/RdEYFuvDtnDwF2oZ1lR+j6yEURyBhW4vVUsf
         a2fg==
X-Gm-Message-State: AB4q+uHtyapqNOya1XQvOJMGQu7nO3KQsSHHrNr73TGVXv3F4myrhZS6
	j2iS4PIa2jNtdqD/qcmASFETVhle3ZHlgqqY/g2H4Vlv7Agxjhe1qKSY
X-Gm-Gg: AZFdTZfbiK0mnS/RtTN4o5rsXpzHRqhgDRKK06yXCz5LD8pFxnxx3NMRe3YWMaQfeUt
	YTPxqYrwuWSL8F/48eOyNkOn69ZE/BhpBDbp8xh3oKC6JkLs7Bt3i2q1Q5fM/u4WEQanapMH5FW
	trFBf3gA8akpgGxTq7cRCCUdusBW+WN1kyFbQcMMZrLoJNKcoItP/X454p74WwZQBNQf/dNnBJN
	7UHWVn8eC9iF8uuGq7xCuLrn5u07U833td0AmLXc1swxhwCVTz+oldNtZX2ji6r+3yGROhghQn6
	5T1A4g+4pgwQGa9eqA6yVzmDAlSMKmg+J4Bvmmz01YVqyahoXXHCFievTY/9Wtgmv47qlxTcvdU
	BsXu7ftqH6DGseva80IrHDO2Iofn7c2yYJQRvQPeCrFMysJ69Y/ZDY+wfhoHfNanw29jwUXfxCK
	7IGyBaObCEwXL84Z3sR6+mfoLehPXZghbB3ti7w8q5wy2Z9yV1WSFTy/bTZevdsQpoSU/RwjxR5
	T+9pdDvplHPm+FJOR2IJQ1jk6//YTepPh0zMHT9qQXF/F4BHK7Z/PWYoABf35dKjqwkAUzS4d0i
	dmqOm4d0gare0hpaHtIL8lJX/p1pMgJ/ucJ1KcqDLqAz2feBivAoYChq7tVwY8KK9NyxVED8mwM
	Xb+Y8Q2JhwUHpDiR082pAXw3/fB9FaQ==
X-Received: by 2002:a17:90b:4a49:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3b98f6bbf05mr777317a91.51.1797565765689;
        Thu, 17 Dec 2026 19:49:25 -0800 (PST)
Received: from ?IPV6:2405:201:d028:10ff:4562:5d08:cd88:4829? ([2405:201:d028:10ff:4562:5d08:cd88:4829])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm19330236a91.14.2026.12.17.19.49.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 19:49:24 -0800 (PST)
Message-ID: <def78d80-be28-496c-85df-ec9c25c99b42@gmail.com>
Date: Fri, 18 Dec 2026 09:19:20 +0530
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
Subject: Re: [PATCH 2/4] remoteproc: qcom: Fix bounds check in
 qcom_pas_da_to_va()
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, andersson@kernel.org,
 mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
 quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-3-atul.akella@gmail.com>
 <4e5a3fbf-0056-4645-af2c-da32afb54aec@oss.qualcomm.com>
Content-Language: en-US
From: Atul Akella <atul.akella@gmail.com>
In-Reply-To: <4e5a3fbf-0056-4645-af2c-da32afb54aec@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09-12-2026 21:44, Konrad Dybcio wrote:
> On 11/6/26 7:43 PM, Atul Akella wrote:
>> offset is calculated as da - pas->mem_reloc and stored in a
>> 32 bit signed int, while da and pas->mem_reloc are both u64.
>> For a sufficiently small da, the 64bit difference is truncated
>> into the 32 bit int, bypassing the offset < 0 underflow check
>> with a small positive value. Additionally, offset + len >
>> pas->mem_size can itself overflow when offset and len are both
>> large, providing a second bypass.
>>
>> da and len come from firmware's ELF program headers via
>> rproc_da_to_va(), and the result is used by the ELF loader
>> to write firmware segments, so a malformed firmware image can
>> cause writes outside the carveout.
>>
>> Rewrite the bounds check entirely in u64 arithmetic. Reject
>> underflow before computing offset (da < pas->mem_reloc).
>> Replace the addition based overflow check with a
>> subtraction based one (len > pas->mem_size - offset) so no
>> intermediate sum can wrap.
>>
>> Fixes: b9e718e950c3 ("remoteproc: Introduce Qualcomm ADSP PIL")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Atul Akella <atul.akella@gmail.com>
>> ---
> 
> https://lore.kernel.org/linux-arm-msm/20260921-b4-q6v5_address_truncation_fixes_upstream-v1-1-f19b4b947bba@oss.qualcomm.com/
> 
> Konrad

Looks like I missed that. I'll withdraw this patch.
