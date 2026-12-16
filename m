Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419003;
	b=IMW4dy4APxnyunJPGq35yVdQ9XnriJRBqW5V8k/3+waB2mvX/0SxjynDcOXAkMFsAUnq
	 oGrWfUQ7JFF88j8veigbnYUnGXJTzL8CVqlQvbwbhHdydIwn6LBxybfoNfbGVit/18Qoa
	 FOmN28glC8X1KqAxVpMDds/tYurtl6PdpgrwP621ZJLJZosGXevKw/8FC41mCu5jQsnAX
	 qIQCuS2djq475Nv3MUgE2Shtrpbn+tVrpq+w6WiOnjM+qLTst2KWGu+rMUzcEf5dBdLqQ
	 ywFh/QWFurm3e2V3TLl0SkGxNaj+hc9HD2ilxZQaGkM/sBOMsLgSCJPrF4WLRVIOTdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BDzM3t+qV8bGZ1U80A0nZ6nOnCPhRmjI0hiJ/7cf4mk=;
	b=iN1IlphgL1g0IpVfVzvSzfMs5YYTATPOq5IKNXKtVO+r0s9fO4IUKkhOKRYx1bwoEa8i
	 HXb/zlknTTNOdcrNawfu5CHmcjgx6gtvyaVvyxBrvX8X1/fPw9YjqstntU8MttuCDSRX2
	 YGPlxun21DvLMgp0XjLq7ny3PH8eVoCiAdNlv+R/unR4R4n1hTDR7gfGOjX2o+VNRbrrj
	 GjFWAUqeY8R+2SjAfkPvzLHR1qAVzC6/sgN9fYz8DaTuTs47k1k2gH89qquMsaJCUku/x
	 OClcsBz/RfMRGcQwGGN26o6EpxGvzsmTJStQp/67wXzknfI0dwrmrEOSbh40oosMTiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cw/NMrQG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2cLLt7E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E497606A320
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 11:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E497606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cw/NMrQG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2cLLt7E
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8Awdh3435763
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 11:03:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BDzM3t+qV8bGZ1U80A0nZ6nOnCPhRmjI0hiJ/7cf4mk=; b=cw/NMrQGiq5ytxER
	mQpfnzmeaMqLlmBS6bIm8/ZXqYZb4O3nZ6VOpX/aZ+zXHk4CTIBsvU8WISZ4N6Zc
	4nxMLUvP5DUWaVrgwXI7xlRO1d/GF0Uzs42VX0EZzcKHCBj6YZ2NAFOxyy5L7No2
	9LvWTJADoGZ0RbOM2zcXWDVtnkU4q2/MzkSfOMcXOhNcxu3f4Tm42cne4wafVOpb
	hwnvkaUs9FdXPsnwqYeV84kE7KbM6aNIrdJ8OmatOUrfRXcjoy9ui2uTtX97uMOE
	yDjlVEpqkUCHrm6dbSx8ayet6riuJknaKQ5+GFu3DofyWlqkuCnAPrm8fy5IGYZu
	UXSHAw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2c50-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 11:03:22 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2ca26a454so53254137.3
        for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 03:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419001; x=1798023801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDzM3t+qV8bGZ1U80A0nZ6nOnCPhRmjI0hiJ/7cf4mk=;
        b=W2cLLt7EGLQCQbZBAu2f5sPfgB7uJsm4YP3RbLOcAXCzPpRPiVPs2ALar6UtDjRRxW
         7t2CBdYKsVbdE2W5HwokG1oJyDBuxPvydCZsOR2xPnsKv8nTt6z8zq0LBY8F61HyVP4J
         mT2x3waqJodvkUR5U3ZLr0YVKq16oiZ4TSEQqb0ExCppSRFiGUDtmD3YZxc0Eww4g6/c
         7b44HQpT/amdcrm/RJirz58O2qV5y+laSleZMXdpzy1LF4suBo6AHhDkAK1zuJYUAkto
         AoAIY2RNrNdzB68m8n3dTqAMzNiDLQeIESrdvWpYwgDwnoSTNO44cARvyeDLGVLtk2ix
         foag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419001; x=1798023801;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BDzM3t+qV8bGZ1U80A0nZ6nOnCPhRmjI0hiJ/7cf4mk=;
        b=1U8g88LgpEHS0BuoZ5pPVhEXuGU+ThJeINAxGInhToU2pTXBzLjsYguK1ZAAnRJugK
         xDjsXlkro0U5rNTR58I0CVkN3P7rBFTloarfDnG9+F0yjjaEpFoJUTPuzx6HL2RcDDRJ
         0oF9ZkDFJ1rAvT3ZqViFQDf0siz5FwD3T6FUV/Jw1JoEYdtv4qgjxdPF//dpLCKtyS26
         ctBQRtWCkttfZnNcWmzNHJSQ9Ybe/ikthNNBzRxiJ6Z8nDnWXSMMsEdjsct+w34MhuEs
         Z232f8ihrUnTihMjbnKPFrBvSBuAEj/tseMZRXZQp5E3cPSyLaJPCDi4Htslbo8v4COL
         imkw==
X-Forwarded-Encrypted: i=1; AL+hErFj0AneWcvt9/jJqXGIYEKHNJPjxvbITSVF03uydoezxWZWrvvBNEOGCfhT3hHJEI6J3CZuDfSdCGi8rmZA8M0N@vger.kernel.org
X-Gm-Message-State: AB4q+uGl9PHZueCLynsKGI+bEHSGhVgxF0Qsr5AN3GzTn/yS3YApTK/Z
	kbE+GehPhtc3NZgHRN9vAlXudMGnIAgtTtFSYVj080XxjezPiz7EBBFMozUxZUZlnPq/5TcGcYG
	8Jq/utubTuGtsBUqRGOnsamZ2Ge/fdwLxIjYbm1Z8pUUFOzl7fSVNYZDavXtuoNYjnkFj1/bT
X-Gm-Gg: AZFdTZcEO1QYP2UqMH7aHvTWnLPK/CiZWMU27rU53FTukEpUd4QxFeFEDbZLBcyggY/
	s+eew93qDSW28933vh92XXg8bBQh+inUTj5DNIWm3HPI+4qcozfO4Vai+/DsIcXfPPxKU46DeQU
	lu805CSdZmOr0zw4v5iqkzF96sdp/W42OQVfhY5SLj142V9yhgpkrhIAJ3ifnX3mxoTZZ+cULSg
	eyv8RIMkwfnqJgX/1i/ZbdYf7p5S9cSHE0VuAZChBWtmoblxMAx3wQTB7tTRnCcutmazvErlP7P
	wLI3w+WTq6SA/iFx/f3i0BfWBF3SnxAjEBYoMQrYIrmexWIIh2YshJZAoFs0zGyVMPFBY+8wiLO
	aRjjShfI3K2dcxL7e7bUHIhDok1nRZ9tF31ez4q28yDnLenNsGzAH6+rTVloafa9kMrAKw/vcud
	7jnn+G2A==
X-Received: by 2002:a05:6122:3408:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1ab2f7016mr1777552e0c.0.1797419001399;
        Wed, 16 Dec 2026 03:03:21 -0800 (PST)
X-Received: by 2002:a05:6122:3408:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1ab2f7016mr1777527e0c.0.1797419000899;
        Wed, 16 Dec 2026 03:03:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefa4sm68165466b.53.2026.12.16.03.03.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:03:20 -0800 (PST)
Message-ID: <8dde1f28-e4c0-4c96-9539-299eaa4faa26@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:03:18 +0100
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
Subject: Re: [PATCH] remoteproc: qcom_q6v5_mss: Release the QMP handle on
 probe failure
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        andersson@kernel.org, mathieu.poirier@linaro.org
Cc: sibi.sankar@oss.qualcomm.com, swboyd@chromium.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261211052810.4075264-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211052810.4075264-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: GDsJsdzFGEpQY3zh60-Z9XVwH2RgCPqr
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b226ffa cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=EsNEGHMwxWEYKi4iS0gA:9 a=QEXdDO2ut3YA:10
 a=ZXulRonScM0A:10 a=crWF4MFLhNY0qMRaF8an:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: GDsJsdzFGEpQY3zh60-Z9XVwH2RgCPqr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfXwbaG9jxjyMib
 5FN5V6HCzXzjnm9RXRBty62IBViL6pxTFfkciqdU59lpMncYYdw6ie1VH+3Kl0OVWWEigEzts9Z
 dmY3uwa6XLc+7WXrGrA5V7pbL/08CeA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX5mRcUVi4y5W3
 8xE/j3jpO7SaWcpXDBCJQorHw08oTfVeGW6DBXMeGsNMOyBUJ0PDrjNZb/fpHY92QCQmxNJHS8m
 vLnr/JiXyUvyjM51ugkMLBPCX1j2JEcXe+AmtmvGnmLcSrqrNHS0/HgSPTz8rZUtB+OyDcp3qNW
 /ITFHvUGF3MPe6W3KQ2pxf18XSdPAi6f3gnrg2/W3f9aQ+9neXyZUvENNSQK7wlfRXVk8Hbi2wa
 eMSuyfy8/9d5o9hWVIWZzOqLQyZouxgcskyYR4S7X3MgvCgRjtAjdLvso2DENFIFconURmm8T5r
 iFMGX1OfcqhrFKKEd6C1qX3+iUhFITnuZokszbQ3m95zNzOxWzp2KX8a2iJb/Y8IiYW5XzzCFXB
 YbwTs2VxlVqcgL1bIE40aZFWzSAPH+Osyl15yT8M5oOT+CVoh0nSKsHKW394re3J0fROO53Picq
 9EYZ8M9yYpBYybLvq1A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160043

On 12/11/26 6:28 AM, Gopikrishna Garmidi wrote:
> q6v5_probe() calls qcom_q6v5_init(), which takes a reference on the AOSS
> QMP device with qmp_get(). The reference is dropped by
> qcom_q6v5_deinit(), which only q6v5_remove() calls. If the sysmon
> registration or rproc_add() fails later in probe, the error path removes
> the subdevices but never calls qcom_q6v5_deinit(), so the QMP reference
> leaks.
> 
> Call qcom_q6v5_deinit() in the error path, after the subdevices are
> removed. The earlier qcom_q6v5_init() failure jumps past it, as init
> doesn't hold the reference when it fails.

Sashiko disagrees

https://sashiko.dev/#/patchset/20261211052810.4075264-1-gopikrishna.garmidi%40oss.qualcomm.com

Konrad
