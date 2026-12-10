Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916807;
	b=GDkYlYi7Ady+lPbGY9h1SQy5NwquKOh/gd/QsRrAWFQeWVO5wTPhsVCR/nAYMoosMnR5
	 cUJX9z+6I4XBVpt7M/r9s5xtTRdWjeFPch7nUexJo0hXSt/4PUpke50za8B0NWZqmhVWZ
	 M9dHQ4gZlp0rMYIvL4lyU2VZjcJbWn/ZBOvlU96ODPl6Fx71jbVUjl3ACuPnccg4ixj4b
	 PutrPUDctp5A18lLyDNCjit4W4EjTJrwkB4rdNjjI5DfcCkx5+VwRbXqxCJjX4cMxHy6t
	 kMyBUcKqPp84+pHL3vCl8bHB946GSHBcSI2FomRaBXznIEUcCnwpMcccRf0qwGrX28A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U3OpuYsOS5H1q9iIaIuQ0B6okhdS6gJY16VA6uNjMys=;
	b=eB/50Dkewo4aDjOt0PZ7/hVl4X4+hxMf5GVgqKufiBBBO47AVpiqLuS6G7uZYxLt/LDe
	 CMgz+wlVj85XIdWVhOqF6vlhXamNPO18VxEwYvinb+tT+fM4hrxHr8c/oSy9TkIrYqt0M
	 wbYqnDQA8guXzlsV/ESuGjPBNZunJfAQ/ktEWWTDdegD3cTJNtk9FX/rhVDZI+SCN6vOF
	 3ujl3dnc1F5TU8P86/M7CggCVChrG1zO055Nuyo7JxnGHPKpAd/vYI//cLhrZRhwPgYLc
	 RtngsQEKrxzAMs/F+XH2zfRTpew7o0/Hl9mlx0/oRHZwr5Qykszo/fTZIkqNaPghYIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uz6P8DT7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=byz3pxxB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FBB606A325
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3FBB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uz6P8DT7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=byz3pxxB
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAASX0k2396931
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:33:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U3OpuYsOS5H1q9iIaIuQ0B6okhdS6gJY16VA6uNjMys=; b=Uz6P8DT7oC0b9tKK
	xeVg8GJkMzHmGvqBsy3+Dj4Md909LVoMnWG3KxSuMG5PnyKLWjpTANY7tOR4M/12
	xQRJ8YJ+eFsLBhHUYPLj0oFKTT0lmGPRNk/BTP18sPGlPUFu+6MLEDzIkj7EIxbY
	K3lGzvInPUpfBqQVtti0ex+HAj1lEyMlAFgISOkqp195v081s0wu3WixQzISZGCM
	KpSLzlYu5MdmPTxFlRbu00H/jhh2rF6zTOXHMnXVWqDZ1wjN116HCKNnvdTeq3rB
	QYrmNFCQmg6mQZauR/ItSvFOBV3p7Lf0kKMk4X1WBgG1kROb9OgH+v5CT8RhgmDB
	3ydHGw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2nae0x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:33:26 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f01662579cso179422e0c.1
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 07:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916805; x=1797521605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U3OpuYsOS5H1q9iIaIuQ0B6okhdS6gJY16VA6uNjMys=;
        b=byz3pxxBZDNlzw03IjEwGJisjIkE4eRf0m79fGuhUkvhYFueCwflI/a9ofgYS4TnCF
         N7wvlMVdHACfmJo6vjFRAUZcnum3t1GTquqwup0/iCZvCVeom0I/CfUrxVasAVpnUEah
         bfRo6zfiROMVuy1tLRgK1BGHHqwOQ8BaNr2PBvpk48dLFTKK/grySb3wMGTo8NXdcx2M
         4iLQ94VsGg5QrzzDIgC7PhnfPxwU3nTYDXlqZnGvnxSM9H8PeRHX058tUvQTggY46ZjE
         7T8/2PzYCUnewNj7THgpo587daxqz+osm57ZViOX/PAywIvo2W8kI63L7pWUIPITSuZl
         50/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916805; x=1797521605;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U3OpuYsOS5H1q9iIaIuQ0B6okhdS6gJY16VA6uNjMys=;
        b=hcSjMMsFld5BfFPiXccrRK5W1//KK8XjgUs65UGzJFiIJ2sP+AqNg75kupg+jSHR6U
         JBv8Yx4jfJjiaehNW+vHKvCCTmRqovsxvJhqX5b0Be3IY7xieBIIPRcZskUeYhaCa3fZ
         NoUr4mkvHLhalMmloaHdNfxxB1RsFWmOGhkJiXKGa6rplAFnwPeqvWqhcUE/ry5XSRK+
         esxSS30uYCNNRnmUv6a1R5S+CDZnqYd19dxIXeHfgzEZ25eQOamixp+FFsCTxn8mlzdf
         JBxPMKi4uDcgPhA9eSfz3NeJmUUinXECB0W4XedJ3w+k/evdnfqmPDf71Tyq67Jqiq3f
         26cA==
X-Forwarded-Encrypted: i=1; AL+hErFDHEVV2Cb1nm85wRxtCkuqxGAhvCxDm4kWW03hG2Tx7uL3WjJeTPf2l5sJIYOvLq0XtiTKoyAckiHEVxp+uyLt@vger.kernel.org
X-Gm-Message-State: AB4q+uFnscRR5O3FOEfP5CrGYpINDOQ59GThtpc6Nx+4BM2g2q1wfs/R
	khciA2gcDMaww1vbpbuKw6lP5W8bB+OaGH9VwCQ8eysap0AsGNtaCHqZmWA0FQrzC78uICk89kc
	OR6bPRo3GucFTpoq153q6gS8gA1rb3vkegKNJQDVGBlNEJp5tpgB2sEvHTj8DfTPPxeAenmGd
X-Gm-Gg: AZFdTZfeXPRADGM71nm3aODGDo0WRyJqcqkUkve1lkul/EVk5PVT+vrzTGR8wjJThMt
	aCRT+kasBOgDvKKN/pGQNvJsOA5POmTSN5PxoOWaXnm/IPBI0dYRJ/78y9JAEsv7LnuVcmzmUaZ
	GKGgnvfmsl0jW+GgPqSd/VELSvSPFhixGtgQwseewRdtas+Qr49tKj0YSoWunkRPFZ0FuzlWQrS
	7PCmf3MLa8VmhNmThadsoapuOuN8pRQWN1KEfwhS6CheMDcEGQrggw5QXLrlgyFn9hMV8pdQEEx
	VEfhYOXhRQGysxjh81+wokifjBBO7eR/EOpLFsWwEhT2zDEziT/Q8o86mPjccDqGmwg+lh0IUZS
	QCrwbnlAZeXk8PqVbR4EZal3ItZKnR31NQWoIhA70bgYlDWYwNrKHIjRPQnqcRmCpwjgBlbM=
X-Received: by 2002:a05:6102:2123:b0:7db:1a5a:e397 with SMTP id ada2fe7eead31-7db48f930bcmr3913143137.3.1796916805229;
        Thu, 10 Dec 2026 07:33:25 -0800 (PST)
X-Received: by 2002:a05:6102:2123:b0:7db:1a5a:e397 with SMTP id ada2fe7eead31-7db48f930bcmr3913100137.3.1796916804773;
        Thu, 10 Dec 2026 07:33:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66673e70sm1979029a12.33.2026.12.10.07.33.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:33:24 -0800 (PST)
Message-ID: <ea8eff76-87f5-4a72-905f-0e6d9d0798c1@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:33:21 +0100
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
Subject: Re: [PATCH v3 3/7] soc: qcom: pd-mapper: Add CDSP domain to SC7180
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroksm@mail.ru>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-3-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-3-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX/hNVYMB+1xZ3
 JM0G4edWHJorenzPQTBEFaIq1QU/gvEWVyr9/O2vMxT8eVyNWYIjpC+TUqcK6/0cl/BsZRo6lRU
 CSxuA/+9MeItzAcYBTW0TcpjEXwdKHbU8zLOd0Cxs+xdIjL0O4/agnmjtvYNPe0vLV2csIN878d
 f2MQYa0AQ92GMK9sGuwAqBuHTNfPPZ5nvzrhzWLbY+7ne5NcaDf4HYt9MorKxRHun/uH1Qc9L1j
 AU1LsZHTBPqbuotV9ZuSBLHWQfjurYsJHtx6rDQ6PjBUXRU4m53K1oNrt3ofYeNAsNw3jxVezl5
 Jm3o9cBdbiChoKla/S90dPDvQ6sCZo0EK+8X13kA6mWWRwTfQaPnCnV4OlhrtUHiQgcCtadCxF9
 u2Hd7Pniw0qq8yey307KHsJuYec8+IZkkSRxkmNEHgOVnrF46PSje1bMUzWCMvKcnYOtkYbKXYB
 oqXAwQ9fbiXFdJgq1aA==
X-Proofpoint-ORIG-GUID: KVetFvZaIgSul-g1z1l-zBzTr0MMla4G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX6RyEidc2ORYc
 lJit/Z1dSi2RhVphQLgiyrQo7CRAjH/UnZujFykdH1nyaDcc2h+XEFUrDmmRyM29yWP0gsXhDj2
 rhM8Xao4b6bn6wnMwwUFe0u5sPFuZsM=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1ac646 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=RgBw9RmQAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=YHDNTSqJ_JKDQfqsXdUA:9
 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: KVetFvZaIgSul-g1z1l-zBzTr0MMla4G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> Add CDSP protection domain for SC7180.
> 
> Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
